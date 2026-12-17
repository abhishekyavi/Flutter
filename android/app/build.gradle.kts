plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.clinicbook.hello_world"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.clinicbook.hello_world"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        // Uses the version code from pubspec.yaml. When using split APKs, 1000 * ABI_VERSION
        // is added automatically by Flutter. (https://developer.android.com/studio/build/configure-apk-splits#configure-APK-versions)
        // You can force using the value of versionCode by specifying the `-P force-version-code-ignoring-abi=true`
        // flag during build.
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    // One installable app per dentist. Build with the matching entrypoint:
    // flutter build apk --flavor drsunil -t lib/main_drsunil.dart (see docs/FLAVORS.md).
    buildFeatures {
        resValues = true
    }

    flavorDimensions += "dentist"

    productFlavors {
        create("brightsmile") {
            dimension = "dentist"
            applicationId = "com.clinicbook.brightsmile"
            resValue("string", "app_name", "BrightSmile Dental")
        }
        create("drsharma") {
            dimension = "dentist"
            applicationId = "com.clinicbook.drsharma"
            resValue("string", "app_name", "Sharma Dental Care")
        }
        create("drpatel") {
            dimension = "dentist"
            applicationId = "com.clinicbook.drpatel"
            resValue("string", "app_name", "Patel Smile Studio")
        }
        create("drsunil") {
            dimension = "dentist"
            applicationId = "com.clinicbook.drsunil"
            resValue("string", "app_name", "FacioMax")
        }
    }

    buildTypes {
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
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
