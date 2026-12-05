package = "com.nova.nova_wireguard_tunnel"
version = "1.0"

buildscript {
    val kotlinVersion = "2.4.0"
    repositories { google(); mavenCentral() }
    dependencies {
        classpath("com.android.tools.build:gradle:9.1.0")
        classpath("org.jetbrains.kotlin:kotlin-gradle-plugin:$kotlinVersion")
    }
}

allprojects { repositories { google(); mavenCentral() } }
plugins { id("com.android.library") }

android {
    namespace = "com.nova.nova_wireguard_tunnel"
    compileSdk = 36
    defaultConfig { minSdk = 24 }
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }
    sourceSets { getByName("main") { java.srcDirs("src/main/kotlin") } }
}

kotlin { compilerOptions { jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17 } }

dependencies {
    // Same 16 KB-aligned upstream WireGuard engine version as plugin 0.1.1.
    implementation("com.wireguard.android:tunnel:1.0.20260102")
}
