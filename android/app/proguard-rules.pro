# ---------------------------------------------------------------------------
# Reintro Log — release R8/ProGuard rules
#
# Only add rules here for things that break under minification. Verify each
# of these against the installed plugin version's own README before relying
# on it long-term — these APIs occasionally rename their internal classes.
# ---------------------------------------------------------------------------

# flutter_local_notifications — schedules/serializes notification data via
# reflection-based (de)serialization on the Android side. Losing these
# classes to R8 is the most common cause of "notifications silently stop
# firing after enabling minifyEnabled" bug reports for this plugin.
-keep class com.dexterous.flutterlocalnotifications.** { *; }
-keep class com.dexterous.flutterlocalnotifications.models.** { *; }

# timezone / flutter_local_notifications scheduled-alarm receivers must
# keep their class names intact — they're referenced by string from
# AndroidManifest.xml (<receiver android:name="...">), which R8 can't see.
-keep class * extends android.content.BroadcastReceiver

# sqlite3_flutter_libs — loads its native library via JNI; keep the plugin's
# Java/Kotlin glue so method signatures used by the native side survive.
-keep class io.flutter.plugins.** { *; }

# Drift-generated Dart code talks to sqlite3 purely through Dart FFI, not
# JVM reflection, so it needs no keep rules on the Android/Kotlin side.

# General Flutter engine embedding classes referenced by AndroidManifest.xml
# meta-data / the generated plugin registrant.
-keep class io.flutter.embedding.** { *; }
-keep class io.flutter.plugin.** { *; }

# Keep Parcelable CREATOR fields (needed by several platform-channel plugins
# that hand Android system APIs a Parcelable, e.g. notification actions).
-keepclassmembers class * implements android.os.Parcelable {
    public static final ** CREATOR;
}

# Flutter's embedding ships FlutterPlayStoreSplitApplication /
# PlayStoreDeferredComponentManager for Play Feature Delivery (dynamic
# feature modules / split installs). This app doesn't use deferred
# components, so the actual com.google.android.play.core.* classes are
# never on the classpath — but R8's full-mode shrinker still errors on
# every reference to a class it can't resolve, even in this dead code
# path. Safe to silence rather than keep, since nothing calls it at
# runtime. See https://github.com/flutter/flutter/issues/165646.
-dontwarn com.google.android.play.core.**
-dontwarn io.flutter.embedding.engine.deferredcomponents.**

# Keep line numbers so crash stack traces from Play Console stay readable.
-keepattributes SourceFile,LineNumberTable
-renamesourcefileattribute SourceFile
