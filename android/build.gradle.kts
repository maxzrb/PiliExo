import java.nio.file.FileSystems
import java.nio.file.Files
import org.jetbrains.kotlin.gradle.tasks.KotlinCompile

allprojects {
    repositories {
        maven("https://developer.huawei.com/repo/") {
            content { includeGroup("com.huawei.hms") }
        }
        // Flutter 引擎由 Flutter 仓库提供，避免先访问其他仓库而中断解析。
        google {
            content { excludeGroup("io.flutter") }
        }
        mavenCentral {
            content { excludeGroup("io.flutter") }
        }
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}

subprojects {
    afterEvaluate {
        // 插件在配置阶段把校验过的原始 JAR 复制到构建目录。仅剔除输出副本里的
        // 同名核心，保留事件循环和 JNI 助手，确保打包的是项目自带的 mpv。
        if (project.name == "media_kit_libs_android_video") {
            val output = project.layout.buildDirectory.dir("output").get().asFile
            project.fileTree(output).matching { include("default-*.jar") }.forEach { jar ->
                val abi = jar.name.removePrefix("default-").removeSuffix(".jar")
                FileSystems.newFileSystem(jar.toPath(), emptyMap<String, Any>()).use { archive ->
                    Files.deleteIfExists(archive.getPath("/lib/$abi/libmpv.so"))
                }
            }
        }

        if (project.extensions.findByName("android") != null) {
            val androidExtension =
                project.extensions.getByName("android") as com.android.build.gradle.BaseExtension

            if (androidExtension.namespace == null) {
                androidExtension.namespace = project.group.toString()
            }

            androidExtension.compileOptions {
                sourceCompatibility = JavaVersion.VERSION_21
                targetCompatibility = JavaVersion.VERSION_21
            }

            project.tasks.withType<KotlinCompile>().configureEach {
                compilerOptions {
                    jvmTarget.set(org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_21)
                }
            }

            val pluginCompileSdkStr = androidExtension.compileSdkVersion
            val pluginCompileSdk = pluginCompileSdkStr
                ?.removePrefix("android-")
                ?.toIntOrNull()
            if (pluginCompileSdk != null && pluginCompileSdk < 36) {
                project.logger.error(
                    "Warning: Overriding compileSdk version in Flutter plugin: ${project.name} " +
                            "from $pluginCompileSdk to 36 (to work around https://issuetracker.google.com/issues/199180389).\n" +
                            "If there is not a new version of ${project.name}, consider filing an issue against ${project.name} " +
                            "to increase their compileSdk to the latest (otherwise try updating to the latest version)."
                )
                androidExtension.setCompileSdkVersion(36)
            }
        }

        project.buildDir = File(rootProject.buildDir, project.name)
    }
}

subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
