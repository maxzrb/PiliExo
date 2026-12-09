/**
 * This file is a part of media_kit (https://github.com/media-kit/media-kit).
 * <p>
 * Copyright © 2021 & onwards, Hitesh Kumar Saini <saini123hitesh@gmail.com>.
 * All rights reserved.
 * Use of this source code is governed by MIT license that can be found in the LICENSE file.
 */
package com.alexmercerind.media_kit_video;

import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.view.Surface;
import android.view.View;
import android.widget.FrameLayout;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.HashMap;
import java.util.Locale;

import io.flutter.embedding.android.FlutterActivity;
import io.flutter.embedding.android.FlutterFragmentActivity;
import io.flutter.embedding.android.FlutterView;
import io.flutter.embedding.engine.FlutterEngine;
import io.flutter.embedding.engine.FlutterJNI;
import io.flutter.plugin.common.MethodChannel;
import io.flutter.view.TextureRegistry;


public class VideoOutput {
    public long id = 0;
    public long wid = 0;

    private Surface surface;
    private final TextureRegistry.SurfaceTextureEntry surfaceTextureEntry;
    private int surfaceWidth = 1;
    private int surfaceHeight = 1;
    private boolean frameDeliveryEnabled = false;
    private int pendingDropFrames = 0;
    private final Handler frameHandler = new Handler(Looper.getMainLooper());
    private Runnable enableFrameDeliveryRunnable;

    private boolean flutterJNIAPIAvailable;
    private final Method newGlobalObjectRef;
    private final Method deleteGlobalObjectRef;
    private boolean waitUntilFirstFrameRenderedNotify;

    private long handle;
    private MethodChannel channelReference;

    private final Object lock = new Object();
    VideoOutput(long handle, MethodChannel channelReference, TextureRegistry textureRegistryReference) {
        this.handle = handle;
        this.channelReference = channelReference;
        try {
            flutterJNIAPIAvailable = false;
            waitUntilFirstFrameRenderedNotify = false;
            // com.alexmercerind.mediakitandroidhelper.MediaKitAndroidHelper is part of package:media_kit_libs_android_video & package:media_kit_libs_android_audio packages.
            // Use reflection to invoke methods of com.alexmercerind.mediakitandroidhelper.MediaKitAndroidHelper.
            Class<?> mediaKitAndroidHelperClass = Class.forName("com.alexmercerind.mediakitandroidhelper.MediaKitAndroidHelper");
            newGlobalObjectRef = mediaKitAndroidHelperClass.getDeclaredMethod("newGlobalObjectRef", Object.class);
            deleteGlobalObjectRef = mediaKitAndroidHelperClass.getDeclaredMethod("deleteGlobalObjectRef", long.class);
            newGlobalObjectRef.setAccessible(true);
            deleteGlobalObjectRef.setAccessible(true);
        } catch (Throwable e) {
            Log.i("media_kit", "package:media_kit_libs_android_video missing. Make sure you have added it to pubspec.yaml.");
            throw new RuntimeException("Failed to initialize com.alexmercerind.media_kit_video.VideoOutput.");
        }

        surfaceTextureEntry = textureRegistryReference.createSurfaceTexture();

        try {
            if (!flutterJNIAPIAvailable) {
                flutterJNIAPIAvailable = getFlutterJNIReference() != null;
            }
        } catch (Throwable e) {
            e.printStackTrace();
        }
        Log.i("media_kit", String.format(Locale.ENGLISH, "flutterJNIAPIAvailable = %b", flutterJNIAPIAvailable));
        bindFrameListener();
        if (!flutterJNIAPIAvailable) {
            if (!waitUntilFirstFrameRenderedNotify) {
                waitUntilFirstFrameRenderedNotify = true;
                final HashMap<String, Object> data = new HashMap<>();
                data.put("id", id);
                data.put("wid", wid);
                data.put("handle", handle);
                channelReference.invokeMethod("VideoOutput.WaitUntilFirstFrameRenderedNotify", data);
            }
        }

        try {
            id = surfaceTextureEntry.id();
            Log.i("media_kit", String.format(Locale.ENGLISH, "com.alexmercerind.media_kit_video.VideoOutput: id = %d", id));
        } catch (Throwable e) {
            e.printStackTrace();
        }
    }

    private void bindFrameListener() {
        if (!flutterJNIAPIAvailable) {
            return;
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.LOLLIPOP) {
            surfaceTextureEntry.surfaceTexture().setOnFrameAvailableListener(
                    (texture) -> onFrameAvailable(), new Handler());
        } else {
            surfaceTextureEntry.surfaceTexture().setOnFrameAvailableListener(
                    (texture) -> onFrameAvailable());
        }
    }

    public void dispose() {
        if (enableFrameDeliveryRunnable != null) {
            frameHandler.removeCallbacks(enableFrameDeliveryRunnable);
            enableFrameDeliveryRunnable = null;
        }
        try {
            surfaceTextureEntry.release();
        } catch (Throwable e) {
            e.printStackTrace();
        }
        try {
            surface.release();
        } catch (Throwable e) {
            e.printStackTrace();
        }
        try {
            final Handler handler = new Handler(Looper.getMainLooper());
            handler.postDelayed(() -> {
                try {
                    // Invoke DeleteGlobalRef after a voluntary delay to eliminate possibility of libmpv referencing it sometime in the near future.
                    deleteGlobalObjectRef.invoke(null, wid);
                    Log.i("media_kit", String.format(Locale.ENGLISH, "com.alexmercerind.mediakitandroidhelper.MediaKitAndroidHelper.deleteGlobalObjectRef: %d", wid));
                } catch (Throwable e) {
                    e.printStackTrace();
                }
            }, 5000);
        } catch (Throwable e) {
            e.printStackTrace();
        }
    }

    public long createSurface() {
        synchronized (lock) {
            frameDeliveryEnabled = false;
            pendingDropFrames = 0;
            surfaceWidth = 1;
            surfaceHeight = 1;
            waitUntilFirstFrameRenderedNotify = false;
            if (enableFrameDeliveryRunnable != null) {
                frameHandler.removeCallbacks(enableFrameDeliveryRunnable);
                enableFrameDeliveryRunnable = null;
            }
            releaseCurrentSurface();
            try {
                surfaceTextureEntry.surfaceTexture().setDefaultBufferSize(1, 1);
                surface = new Surface(surfaceTextureEntry.surfaceTexture());
                wid = (long) newGlobalObjectRef.invoke(null, surface);
                id = surfaceTextureEntry.id();
            } catch (Throwable e) {
                e.printStackTrace();
            }
            return wid;
        }
    }

    public HashMap<String, Long> setSurfaceTextureSize(int width, int height) {
        synchronized (lock) {
            if (width <= 1 || height <= 1) {
                return currentIds();
            }
            try {
                surfaceTextureEntry.surfaceTexture().setDefaultBufferSize(width, height);
            } catch (Throwable e) {
                e.printStackTrace();
            }
            surfaceWidth = width;
            surfaceHeight = height;
            frameDeliveryEnabled = false;
            pendingDropFrames = 1;
            if (enableFrameDeliveryRunnable != null) {
                frameHandler.removeCallbacks(enableFrameDeliveryRunnable);
            }
            // 尺寸切换时先把已排队的旧回调排空，再放行新纹理帧。
            enableFrameDeliveryRunnable = () -> {
                synchronized (lock) {
                    frameDeliveryEnabled = true;
                    enableFrameDeliveryRunnable = null;
                }
            };
            frameHandler.postDelayed(enableFrameDeliveryRunnable, 50);
            return currentIds();
        }
    }

    private HashMap<String, Long> currentIds() {
        final HashMap<String, Long> data = new HashMap<>();
        data.put("id", id);
        data.put("wid", wid);
        return data;
    }

    private void releaseCurrentSurface() {
        try {
            if (surface != null) {
                surface.release();
                surface = null;
            }
            if (wid != 0) {
                deleteGlobalObjectRef.invoke(null, wid);
                wid = 0;
            }
        } catch (Throwable e) {
            e.printStackTrace();
        }
    }

    private void onFrameAvailable() {
        synchronized (lock) {
            if (!frameDeliveryEnabled) {
                return;
            }
            if (pendingDropFrames > 0) {
                pendingDropFrames--;
                return;
            }
            deliverFirstFrame();
            markTextureFrameAvailable();
        }
    }

    private void deliverFirstFrame() {
        if (waitUntilFirstFrameRenderedNotify) {
            return;
        }
        waitUntilFirstFrameRenderedNotify = true;
        try {
            final HashMap<String, Object> data = new HashMap<>();
            data.put("handle", handle);
            channelReference.invokeMethod(
                    "VideoOutput.WaitUntilFirstFrameRenderedNotify", data);
            Log.i("media_kit", String.format(Locale.ENGLISH,
                    "VideoOutput.WaitUntilFirstFrameRenderedNotify = %d",
                    handle));
        } catch (Throwable e) {
            e.printStackTrace();
        }
    }

    private void markTextureFrameAvailable() {
        try {
            final FlutterJNI flutterJNI = getFlutterJNIReference();
            if (flutterJNI != null) {
                flutterJNI.markTextureFrameAvailable(id);
            }
        } catch (Throwable e) {
            e.printStackTrace();
        }
    }

    private FlutterJNI getFlutterJNIReference() {
        try {
            FlutterView view = null;
            // io.flutter.embedding.android.FlutterActivity
            if (view == null) {
                view = MediaKitVideoPlugin.activity.findViewById(FlutterActivity.FLUTTER_VIEW_ID);
            }
            // io.flutter.embedding.android.FlutterFragmentActivity
            if (view == null) {
                final FrameLayout layout = (FrameLayout) MediaKitVideoPlugin.activity.findViewById(FlutterFragmentActivity.FRAGMENT_CONTAINER_ID);
                for (int i = 0; i < layout.getChildCount(); i++) {
                    final View child = layout.getChildAt(i);
                    if (child instanceof FlutterView) {
                        view = (FlutterView) child;
                        break;
                    }
                }
            }
            final FlutterEngine engine = view.getAttachedFlutterEngine();
            final Field field = engine.getClass().getDeclaredField("flutterJNI");
            field.setAccessible(true);
            return (FlutterJNI) field.get(engine);
        } catch (Throwable e) {
            e.printStackTrace();
            return null;
        }
    }
}
