import java.io.FileInputStream
import java.util.Properties

plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
}

val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
}

// Versionierung: versionName aus ENV/Tag (CI setzt APP_VERSION_NAME, z. B. aus Tag v1.2.3 -> 1.2.3),
// versionCode aus ENV APP_VERSION_CODE (monoton steigend, z. B. CI-Laufnummer oder aus Tag abgeleitet).
// Fallback fuer lokale Builds: pubspec.yaml (Flutter-Standard).
val envVersionName: String? = System.getenv("APP_VERSION_NAME")?.takeIf { it.isNotBlank() }
val envVersionCode: Int? = System.getenv("APP_VERSION_CODE")?.toIntOrNull()

android {
    namespace = "de.umzugtresor.app"
    compileSdk = 36
    ndkVersion = "27.0.12077973"

    compileOptions {
        // Core Library Desugaring: wird von flutter_local_notifications benoetigt (java.time-APIs).
        isCoreLibraryDesugaringEnabled = true
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        applicationId = "de.umzugtresor.app"
        minSdk = 24
        targetSdk = 36
        versionCode = envVersionCode ?: flutter.versionCode
        versionName = envVersionName ?: flutter.versionName
        multiDexEnabled = true
    }

    signingConfigs {
        create("release") {
            val envStoreFile = System.getenv("KEYSTORE_FILE")
            if (envStoreFile != null) {
                // CI: Keystore wird aus Secret ANDROID_KEYSTORE_BASE64 in eine Temp-Datei dekodiert.
                storeFile = file(envStoreFile)
                storePassword = System.getenv("KEYSTORE_PASSWORD")
                keyAlias = System.getenv("KEY_ALIAS")
                keyPassword = System.getenv("KEY_PASSWORD")
            } else if (keystorePropertiesFile.exists()) {
                // Lokal: android/key.properties (gitignored).
                storeFile = file(keystoreProperties.getProperty("storeFile"))
                storePassword = keystoreProperties.getProperty("storePassword")
                keyAlias = keystoreProperties.getProperty("keyAlias")
                keyPassword = keystoreProperties.getProperty("keyPassword")
            }
        }
    }

    buildTypes {
        release {
            isMinifyEnabled = true
            isShrinkResources = true
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro",
            )
            signingConfig = signingConfigs.getByName("release")
        }
        debug {
            isMinifyEnabled = false
        }
    }
}

flutter {
    source = "../.."
}

dependencies {
    implementation("androidx.multidex:multidex:2.0.1")
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
}
