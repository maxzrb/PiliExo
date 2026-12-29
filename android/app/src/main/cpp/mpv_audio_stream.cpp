#include <jni.h>
#include <dlfcn.h>
#include <cstdint>
#include <climits>
#include <mutex>
#include <unordered_map>

namespace {
// 与项目锁定的 mpv 0.42 include/mpv/stream_cb.h 保持一致。
struct StreamInfo {
    void *cookie;
    int64_t (*read)(void *, char *, uint64_t);
    int64_t (*seek)(void *, int64_t);
    int64_t (*size)(void *);
    void (*close)(void *);
    void (*cancel)(void *);
};
using Open = int (*)(void *, char *, StreamInfo *);
using Register = int (*)(void *, const char *, void *, Open);

JavaVM *vm;
jclass stream_class;
jmethodID open_method, read_method, seek_method, size_method, close_method, cancel_method;

// mpv 的读线程会反复进入这里，只在首次需要时附加，线程退出时再分离。
struct ThreadEnv {
    JNIEnv *env = nullptr;
    bool attached = false;
    ThreadEnv() {
        if (vm->GetEnv(reinterpret_cast<void **>(&env), JNI_VERSION_1_6) == JNI_EDETACHED)
            attached = vm->AttachCurrentThread(&env, nullptr) == JNI_OK;
    }
    ~ThreadEnv() { if (attached) vm->DetachCurrentThread(); }
};

JNIEnv *environment() {
    thread_local ThreadEnv thread;
    return thread.env;
}

bool failed(JNIEnv *env) {
    if (!env->ExceptionCheck()) return false;
    env->ExceptionClear();
    return true;
}

// 取消可从另一线程到达，不能在 close 释放全局引用后解引用旧 cookie。
std::mutex streams_lock;
uintptr_t sequence = 0;
std::unordered_map<void *, jobject> streams;

jobject lookup(JNIEnv *env, void *cookie) {
    std::lock_guard<std::mutex> lock(streams_lock);
    auto it = streams.find(cookie);
    return it == streams.end() ? nullptr : env->NewLocalRef(it->second);
}

int64_t read_stream(void *cookie, char *buffer, uint64_t count) {
    if (!count) return 0;
    JNIEnv *env = environment();
    if (!env || count > INT_MAX) return -1;
    auto stream = lookup(env, cookie);
    if (!stream) return -1;
    // 仅借用本次 mpv 提供的内存，Java 不保存缓冲区，也不经过 Flutter。
    auto dst = env->NewDirectByteBuffer(buffer, static_cast<jlong>(count));
    jint n = dst ? env->CallIntMethod(stream, read_method, dst) : -1;
    if (failed(env)) n = -1;
    if (dst) env->DeleteLocalRef(dst);
    env->DeleteLocalRef(stream);
    return n;
}

int64_t position(void *cookie, jmethodID method, int64_t offset = 0) {
    JNIEnv *env = environment();
    if (!env) return -20;
    auto stream = lookup(env, cookie);
    if (!stream) return -20;
    auto result = method == size_method ? env->CallLongMethod(stream, method)
        : env->CallLongMethod(stream, method, static_cast<jlong>(offset));
    if (failed(env)) result = -20;
    env->DeleteLocalRef(stream);
    return result;
}

int64_t seek_stream(void *cookie, int64_t offset) { return position(cookie, seek_method, offset); }
int64_t size_stream(void *cookie) { return position(cookie, size_method); }

void cancel_stream(void *cookie) {
    JNIEnv *env = environment();
    if (!env) return;
    auto stream = lookup(env, cookie);
    if (!stream) return;
    env->CallVoidMethod(stream, cancel_method);
    failed(env);
    env->DeleteLocalRef(stream);
}

void close_stream(void *cookie) {
    JNIEnv *env = environment();
    if (!env) return;
    jobject stream;
    {
        std::lock_guard<std::mutex> lock(streams_lock);
        auto it = streams.find(cookie);
        if (it == streams.end()) return;
        stream = it->second;
        streams.erase(it);
    }
    env->CallVoidMethod(stream, close_method);
    failed(env);
    env->DeleteGlobalRef(stream);
}

int open_stream(void *, char *uri, StreamInfo *info) {
    JNIEnv *env = environment();
    if (!env) return -13;
    auto name = env->NewStringUTF(uri);
    auto local = name ? env->CallStaticObjectMethod(stream_class, open_method, name) : nullptr;
    if (name) env->DeleteLocalRef(name);
    if (failed(env) || !local) return -13;
    auto stream = env->NewGlobalRef(local);
    env->DeleteLocalRef(local);
    if (failed(env) || !stream) return -13;
    std::lock_guard<std::mutex> lock(streams_lock);
    auto cookie = reinterpret_cast<void *>(++sequence);
    streams.emplace(cookie, stream);
    *info = {cookie, read_stream, seek_stream, size_stream, close_stream, cancel_stream};
    return 0;
}
} // namespace

extern "C" JNIEXPORT jboolean JNICALL
Java_com_maxzrb_piliexo_MpvAudioStream_install(JNIEnv *env, jclass cls, jlong handle) {
    // 注册只在播放器交给页面前执行一次。读流回调禁止反向调用同一实例的 mpv API。
    static void *library = dlopen("libmpv.so", RTLD_NOW | RTLD_LOCAL);
    static auto install = library ? reinterpret_cast<Register>(dlsym(library, "mpv_stream_cb_add_ro")) : nullptr;
    if (!install || !handle) return JNI_FALSE;
    if (!stream_class) {
        if (env->GetJavaVM(&vm) != JNI_OK) return JNI_FALSE;
        open_method = env->GetStaticMethodID(cls, "open", "(Ljava/lang/String;)Lcom/maxzrb/piliexo/MpvAudioStream;");
        read_method = env->GetMethodID(cls, "read", "(Ljava/nio/ByteBuffer;)I");
        seek_method = env->GetMethodID(cls, "seek", "(J)J");
        size_method = env->GetMethodID(cls, "size", "()J");
        close_method = env->GetMethodID(cls, "close", "()V");
        cancel_method = env->GetMethodID(cls, "cancel", "()V");
        if (failed(env)) return JNI_FALSE;
        stream_class = static_cast<jclass>(env->NewGlobalRef(cls));
        if (!stream_class) return JNI_FALSE;
    }
    return install(reinterpret_cast<void *>(handle), "piliaudio", nullptr, open_stream) == 0;
}
