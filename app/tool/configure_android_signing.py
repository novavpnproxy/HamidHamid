#!/usr/bin/env python3
"""Configure an ephemeral Android signing setup from GitHub Actions secrets."""

from __future__ import annotations

import base64
import os
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
ANDROID = ROOT / "android"
APP = ANDROID / "app"


def required_env(name: str) -> str:
    value = os.environ.get(name, "")
    if not value:
        raise SystemExit(f"Required GitHub Actions secret is missing: {name}")
    return value


def property_escape(value: str) -> str:
    return (
        value.replace("\\", "\\\\")
        .replace("\n", "\\n")
        .replace("\r", "\\r")
        .replace(":", "\\:")
        .replace("=", "\\=")
        .replace(" ", "\\ ")
        .replace("#", "\\#")
        .replace("!", "\\!")
    )


def main() -> None:
    encoded_keystore = required_env("ANDROID_KEYSTORE_BASE64")
    store_password = required_env("ANDROID_KEYSTORE_PASSWORD")
    key_alias = required_env("ANDROID_KEY_ALIAS")
    key_password = required_env("ANDROID_KEY_PASSWORD")

    try:
        keystore = base64.b64decode(encoded_keystore, validate=True)
    except (ValueError, base64.binascii.Error) as exc:
        raise SystemExit("ANDROID_KEYSTORE_BASE64 is not valid Base64.") from exc

    if not keystore:
        raise SystemExit("Decoded Android keystore is empty.")

    ANDROID.mkdir(parents=True, exist_ok=True)
    APP.mkdir(parents=True, exist_ok=True)
    keystore_path = APP / "upload-keystore.jks"
    keystore_path.write_bytes(keystore)
    keystore_path.chmod(0o600)

    properties = {
        "storeFile": "upload-keystore.jks",
        "storePassword": store_password,
        "keyAlias": key_alias,
        "keyPassword": key_password,
    }
    properties_path = ANDROID / "key.properties"
    properties_path.write_text(
        "".join(f"{key}={property_escape(value)}\n" for key, value in properties.items()),
        encoding="utf-8",
    )
    properties_path.chmod(0o600)

    kotlin_gradle = APP / "build.gradle.kts"
    groovy_gradle = APP / "build.gradle"
    if kotlin_gradle.is_file():
        gradle_file = kotlin_gradle
        snippet = '''

// NOVA stable release signing; credentials are supplied by CI in android/key.properties.
val novaSigningProperties = java.util.Properties().apply {
    load(java.io.FileInputStream(rootProject.file("key.properties")))
}
android {
    signingConfigs {
        create("novaRelease") {
            keyAlias = novaSigningProperties["keyAlias"] as String
            keyPassword = novaSigningProperties["keyPassword"] as String
            storeFile = file(novaSigningProperties["storeFile"] as String)
            storePassword = novaSigningProperties["storePassword"] as String
        }
    }
    buildTypes {
        getByName("release") {
            signingConfig = signingConfigs.getByName("novaRelease")
        }
    }
}
'''
    elif groovy_gradle.is_file():
        gradle_file = groovy_gradle
        snippet = '''

// NOVA stable release signing; credentials are supplied by CI in android/key.properties.
def novaSigningProperties = new java.util.Properties()
novaSigningProperties.load(new java.io.FileInputStream(rootProject.file('key.properties')))
android {
    signingConfigs {
        create('novaRelease') {
            keyAlias novaSigningProperties['keyAlias']
            keyPassword novaSigningProperties['keyPassword']
            storeFile file(novaSigningProperties['storeFile'])
            storePassword novaSigningProperties['storePassword']
        }
    }
    buildTypes {
        release {
            signingConfig signingConfigs.getByName('novaRelease')
        }
    }
}
'''
    else:
        raise SystemExit("Could not find android/app/build.gradle(.kts).")

    gradle_text = gradle_file.read_text(encoding="utf-8")
    marker = "// NOVA stable release signing; credentials are supplied by CI in android/key.properties."
    if marker not in gradle_text:
        gradle_file.write_text(gradle_text.rstrip() + snippet, encoding="utf-8")

    print("Configured release signing from Actions secrets; secret values were not printed.")


if __name__ == "__main__":
    main()
