plugins {
    id("com.android.application")
}

android {
    namespace = "io.github.anshzinc.ld30"
    compileSdk = 36

    defaultConfig {
        applicationId = "io.github.anshzinc.ld30"
        minSdk = 26
        targetSdk = 36
        versionCode = 1
        versionName = "1.0"
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }
}

dependencies {
    implementation("androidx.webkit:webkit:1.14.0")
    implementation("androidx.core:core:1.17.0")
}
