plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "mm.nexus.app"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    // AGP 8.x disables resValue generation by default; flavors and the
    // defaultConfig below rely on it for @string/app_name.
    buildFeatures {
        resValues = true
    }

    defaultConfig {
        applicationId = "mm.nexus.app"
        // Guide 06 §4: minSdk 24, targetSdk 35.
        minSdk = 24
        targetSdk = 35
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        // Fallback so unflavored builds still resolve @string/app_name;
        // each flavor overrides this below.
        resValue("string", "app_name", "Nexus")
    }

    // Flavor suffixes keep dev/stg installable side by side with prod
    // (guide 06 §4). App names stay distinct via the manifest label below.
    flavorDimensions += "env"
    productFlavors {
        create("dev") {
            dimension = "env"
            applicationIdSuffix = ".dev"
            versionNameSuffix = "-dev"
            resValue("string", "app_name", "Nexus Dev")
        }
        create("stg") {
            dimension = "env"
            applicationIdSuffix = ".stg"
            versionNameSuffix = "-stg"
            resValue("string", "app_name", "Nexus Stg")
        }
        create("prod") {
            dimension = "env"
            resValue("string", "app_name", "Nexus")
        }
    }

    buildTypes {
        release {
            // Release signing is provisioned in Phase 14 (D-0xx keystore);
            // debug keys keep `flutter run --release` working until then.
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}
