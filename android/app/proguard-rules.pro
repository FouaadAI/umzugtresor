# UmzugTresor ProGuard/R8-Regeln
# Drift/SQLite und Kryptografie duerfen nicht entfernt/umbenannt werden.
-keep class de.umzugtresor.app.** { *; }
-keep class drift.** { *; }
-keep class org.sqlite.** { *; }
-dontwarn org.sqlite.**
# PDF-Bibliotheken
-keep class com.github.barteksc.pdfviewer.** { *; }
-dontwarn com.github.barteksc.pdfviewer.**

# ---------------------------------------------------------------------------
# flutter_local_notifications 18.0.1: Gson-Regeln (woertlich aus dem
# offiziellen Beispiel des Plugins, example/android/app/proguard-rules.pro).
# Ohne diese Regeln entfernt R8 die Gson-Generics (Signature-Attribut),
# und das Plugin scheitert im Release-Build beim Laden geplanter
# Benachrichtigungen mit "Missing type parameter." (Fehler 1, v1.5.1).
## Gson rules
# Gson uses generic type information stored in a class file when working with fields. Proguard
# removes such information by default, so configure it to keep all of it.
-keepattributes Signature

# For using GSON @Expose annotation
-keepattributes *Annotation*

# Gson specific classes
-dontwarn sun.misc.**
#-keep class com.google.gson.stream.** { *; }

# Prevent proguard from stripping interface information from TypeAdapter, TypeAdapterFactory,
# JsonSerializer, JsonDeserializer instances (so they can be used in @JsonAdapter)
-keep class * extends com.google.gson.TypeAdapter
-keep class * implements com.google.gson.TypeAdapterFactory
-keep class * implements com.google.gson.JsonSerializer
-keep class * implements com.google.gson.JsonDeserializer

# Prevent R8 from leaving Data object members always null
-keepclassmembers,allowobfuscation class * {
  @com.google.gson.annotations.SerializedName <fields>;
}

# Retain generic signatures of TypeToken and its subclasses with R8 version 3.0 and higher.
-keep,allowobfuscation,allowshrinking class com.google.gson.reflect.TypeToken
-keep,allowobfuscation,allowshrinking class * extends com.google.gson.reflect.TypeToken
