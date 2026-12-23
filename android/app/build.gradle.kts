import java.util.Properties
import java.io.FileInputStream

plugins {
    id("com.android.application")
    // Flutter Gradle Plugin must be applied after the Android and Kotlin plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// Load release signing credentials from the local, untracked key.properties file.
val keyPropertiesFile = rootProject.file("key.properties")
val keyProperties = Properties()
val hasReleaseSigning = keyPropertiesFile.exists()
val allowDebugReleaseSigning =
    (project.findProperty("allowDebugReleaseSigning")?.toString()?.toBoolean() == true)

if (hasReleaseSigning) {
    keyProperties.load(FileInputStream(keyPropertiesFile))
} else if (allowDebugReleaseSigning) {
    // Explicit opt-in for local QA release builds only.
    logger.warn(
        "WARNING: android/key.properties not found -- proceeding with DEBUG " +
            "signing because -PallowDebugReleaseSigning=true was set. " +
            "This build is NOT suitable for Google Play or real distribution."
    )
}

gradle.taskGraph.whenReady {
    val runsReleaseBuild = allTasks.any { task ->
        task.project == project &&
            task.name.contains("Release") &&
            (task.name.startsWith("assemble") ||
                task.name.startsWith("bundle") ||
                task.name.startsWith("package") ||
                task.name.startsWith("sign"))
    }
    if (runsReleaseBuild && !hasReleaseSigning && !allowDebugReleaseSigning) {
        throw GradleException(
            "Release build requires android/key.properties. " +
                "Configure release signing credentials, or pass " +
                "-PallowDebugReleaseSigning=true for local debug-signed testing."
        )
    }
}

android {
    namespace = "com.reintrolog.app"
    compileSdk = 37
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
        isCoreLibraryDesugaringEnabled = true
    }

    defaultConfig {
        applicationId = "com.reintrolog.app"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        if (hasReleaseSigning) {
            create("release") {
                storeFile = file(keyProperties.getProperty("storeFile"))
                storePassword = keyProperties.getProperty("storePassword")
                keyAlias = keyProperties.getProperty("keyAlias")
                keyPassword = keyProperties.getProperty("keyPassword")
            }
        }
    }

    buildTypes {
        release {
            // Use the configured release keystore; otherwise use debug signing
            // for local release builds only.
            signingConfig = if (hasReleaseSigning) {
                signingConfigs.getByName("release")
            } else {
                signingConfigs.getByName("debug")
            }

            // Shrink + obfuscate the release build.
            isMinifyEnabled = true
            isShrinkResources = true
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro",
            )

            // Upload full native debug symbols for the bundled sqlite3
            // native library so Play Console can symbolicate NDK crashes
            // in the Play Console vitals dashboard instead of showing
            // raw addresses.
            ndk {
                debugSymbolLevel = "FULL"
            }
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.5")
}

flutter {
    source = "../.."
}