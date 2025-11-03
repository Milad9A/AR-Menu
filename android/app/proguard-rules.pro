# AR Flutter Plugin - Sceneform ProGuard Rules
# Keep all Sceneform classes
-keep class com.google.ar.sceneform.** { *; }
-dontwarn com.google.ar.sceneform.**

# Keep animation classes
-keep class com.google.ar.sceneform.animation.** { *; }
-dontwarn com.google.ar.sceneform.animation.**

# Keep assets classes
-keep class com.google.ar.sceneform.assets.** { *; }
-dontwarn com.google.ar.sceneform.assets.**

# Keep rendering classes
-keep class com.google.ar.sceneform.rendering.** { *; }
-dontwarn com.google.ar.sceneform.rendering.**

# Keep utilities classes
-keep class com.google.ar.sceneform.utilities.** { *; }
-dontwarn com.google.ar.sceneform.utilities.**

# Keep Desugar runtime
-keep class com.google.devtools.build.android.desugar.runtime.** { *; }
-dontwarn com.google.devtools.build.android.desugar.runtime.**

# Keep ARCore classes
-keep class com.google.ar.core.** { *; }
-dontwarn com.google.ar.core.**

# Keep all native methods
-keepclasseswithmembernames class * {
    native <methods>;
}
