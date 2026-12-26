import java.util.Properties
import java.io.FileInputStream

plugins {
    id("com.android.application")
    // START: FlutterFire Configuration
    id("com.google.gms.google-services") apply false
    id("com.google.firebase.crashlytics") apply false
    // END: FlutterFire Configuration
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// Set by tool/screenshots/capture.py. That build has an app id of its own, so
// it installs beside the real app, and has no Firebase to report to.
val screenshots = System.getenv("SCREENSHOTS") == "1"
if (!screenshots) {
    apply(plugin = "com.google.gms.google-services")
    apply(plugin = "com.google.firebase.crashlytics")
}

val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
}

android {
    namespace = "com.pranta.the_accountant"
    // compileSdk = flutter.compileSdkVersion
    compileSdk = 37
    // ndkVersion = flutter.ndkVersion
    // ndkVersion = "29.0.13113456"
    ndkVersion = "29.0.14206865"

    compileOptions {
        // Flag to enable support for the new language APIs
        isCoreLibraryDesugaringEnabled = true
        sourceCompatibility = JavaVersion.VERSION_18
        targetCompatibility = JavaVersion.VERSION_18
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.pranta.theaccountant" + if (screenshots) ".screenshots" else ""
        // flutter local notifications
        multiDexEnabled = true
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        // minSdk = flutter.minSdkVersion
        minSdk = 24
        targetSdk = flutter.targetSdkVersion
        // flutter_inapp_purchase ships one Android module per store (play /
        // amazon / horizon) behind a "platform" product flavour dimension the
        // app itself does not declare. Without this the build cannot resolve
        // which one to link.
        missingDimensionStrategy("platform", "play")
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    // Flutter 3.50 hands its assets to AGP's own asset merger, whose default
    // ignore list skips every dotfile (".*"). That silently left `.env` out
    // of the APK and the app died at start-up loading it. Same list as AGP's
    // default, minus the dotfile rule.
    androidResources {
        ignoreAssetsPatterns.clear()
        ignoreAssetsPatterns.addAll(
            listOf(
                "!.svn", "!.git", "!.ds_store", "!*.scc", "<dir>_*",
                "!CVS", "!thumbs.db", "!picasa.ini", "!*~",
            )
        )
    }

    signingConfigs {
        create("release") {
            keyAlias = keystoreProperties["keyAlias"] as String
            keyPassword = keystoreProperties["keyPassword"] as String
            storeFile = keystoreProperties["storeFile"]?.let { file(it) }
            storePassword = keystoreProperties["storePassword"] as String
        }
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("release")
            isMinifyEnabled = true
            isShrinkResources = true
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_18
    }
}

dependencies {
    implementation("androidx.window:window:1.0.0")
    implementation("androidx.window:window-java:1.0.0")
    implementation("com.google.firebase:firebase-iid:21.1.0")
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
}

flutter {
    source = "../.."
}
