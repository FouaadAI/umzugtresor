# UmzugTresor ProGuard/R8-Regeln
# Drift/SQLite und Kryptografie duerfen nicht entfernt/umbenannt werden.
-keep class de.umzugtresor.app.** { *; }
-keep class drift.** { *; }
-keep class org.sqlite.** { *; }
-dontwarn org.sqlite.**
# PDF-Bibliotheken
-keep class com.github.barteksc.pdfviewer.** { *; }
-dontwarn com.github.barteksc.pdfviewer.**
