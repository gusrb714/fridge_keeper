plugins {
    id("com.android.application")
    id("kotlin-android")

    // ✅ Firebase
    id("com.google.gms.google-services")

    // Flutter 플러그인 (항상 마지막)
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.fridge_keeper"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        applicationId = "com.example.fridge_keeper"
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
}

flutter {
    source = "../.."
}

dependencies {
    // ✅ Firebase 버전 통합 관리 (필수)
    implementation(platform("com.google.firebase:firebase-bom:34.10.0"))

    // ✅ 기본
    implementation("com.google.firebase:firebase-analytics")

    // ✅ 로그인 / DB
    implementation("com.google.firebase:firebase-auth")
    implementation("com.google.firebase:firebase-firestore")
}