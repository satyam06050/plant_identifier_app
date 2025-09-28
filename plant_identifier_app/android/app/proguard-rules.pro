# Keep ML Kit base classes (for Latin/English text recognition)
-keep class com.google.mlkit.vision.text.*Options { *; }
-keep class com.google.mlkit.vision.text.*Options$Builder { *; }

# Keep the entire ML Kit package (if needed)
-dontwarn com.google.mlkit.**
-keep class com.google.mlkit.** { *; }