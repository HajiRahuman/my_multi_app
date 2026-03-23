plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.my_multi_app"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion
    println(">>> Using NDK Version: ${ndkVersion}")
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        applicationId = "com.example.my_multi_app"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }

    // 🔹 Define product flavors
    flavorDimensions += "version"
    productFlavors {
        create("clientA") {
            dimension = "version"
            applicationIdSuffix = ".clientA"
            versionNameSuffix = "-clientA"
            resValue("string", "app_name", "Client A App")
        }
        create("clientB") {
            dimension = "version"
            applicationIdSuffix = ".clientB"
            versionNameSuffix = "-clientB"
            resValue("string", "app_name", "Client B App")
        }
        create("free") {
            dimension = "version"
            applicationIdSuffix = ".free"
            versionNameSuffix = "-free"
            resValue("string", "app_name", "Free App")
        }
        create("paid") {
            dimension = "version"
            applicationIdSuffix = ".paid"
            versionNameSuffix = "-paid"
            resValue("string", "app_name", "Paid App")
        }
    }
}

flutter {
    source = "../.."
}
