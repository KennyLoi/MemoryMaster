import java.util.Properties
import java.io.FileInputStream

plugins {
    id("com.android.application")
    // START: FlutterFire Configuration
    id("com.google.gms.google-services")
    // END: FlutterFire Configuration
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// Load keystore properties from key.properties file
// Note: rootProject refers to android/ directory, so key.properties should be in android/
val keystorePropertiesFile = rootProject.file("key.properties")
val keystoreProperties = Properties()
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
}

android {
    // ⚠️ CRITICAL: Update namespace to match your applicationId above
    namespace = "io.kenny.memorymaster"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
        isCoreLibraryDesugaringEnabled = true
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        // ⚠️ CRITICAL: Change to your unique Application ID before publishing!
        // Format: com.yourcompany.appname (e.g., com.yourcompany.memorymaster)
        // This MUST be unique and cannot be changed after publishing!
        // See: https://developer.android.com/studio/build/application-id.html
        applicationId = "io.kenny.memorymaster"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        // Release signing configuration
        // Only create if keystore.properties exists (i.e., keystore is set up)
        if (keystorePropertiesFile.exists()) {
            create("release") {
                keyAlias = keystoreProperties["keyAlias"] as String?
                keyPassword = keystoreProperties["keyPassword"] as String?
                storeFile = keystoreProperties["storeFile"]?.let { rootProject.file(it) }
                storePassword = keystoreProperties["storePassword"] as String?
            }
        }
    }

    buildTypes {
        release {
            // Enable R8 minification with ProGuard rules
            isMinifyEnabled = true
            isShrinkResources = true
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
            
            // Use release signing config if available, otherwise fall back to debug
            // ⚠️ IMPORTANT: Make sure you've created the keystore and key.properties file
            // before building for release!
            signingConfig = if (keystorePropertiesFile.exists()) {
                signingConfigs.getByName("release")
            } else {
                signingConfigs.getByName("debug")
            }
        }
    }
}

dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.0.4")
    implementation("com.huawei.hms:base:6.11.0.301")
    implementation("androidx.activity:activity-ktx:1.9.3")
}

// Play updates are rejected unless Billing Library is 8.0.0+. Pin 9.1.0 so a
// transitive SDK cannot silently pull an older Play Billing artifact.
configurations.configureEach {
    resolutionStrategy.eachDependency {
        if (requested.group == "com.android.billingclient") {
            useVersion("9.1.0")
            because("Google Play requires Billing Library 8+; 9.1.0 is current")
        }
    }
}


flutter {
    source = "../.."
}
