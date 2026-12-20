name: Build Pagi AAB
on:
  push:
    branches: [ main ]
  workflow_dispatch:

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - name: Checkout
        uses: actions/checkout@v4

      - name: Setup Java
        uses: actions/setup-java@v4
        with:
          distribution: 'temurin'
          java-version: '17'

      - name: Setup Flutter
        uses: subosito/flutter-action@v2
        with:
          flutter-version: '3.24.0'
          channel: 'stable'
          cache: true

      - name: Save main.dart
        run: cp lib/main.dart /tmp/pagi_main.dart

      - name: Create Flutter Project
        run: flutter create . --project-name pagi --org com.pagi.app --platforms android

      - name: Restore main.dart
        run: cp /tmp/pagi_main.dart lib/main.dart

      - name: Add video_player
        run: flutter pub add video_player

      - name: Create Keystore
        run: |
          keytool -genkey -v -keystore android/app/upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload -storepass 123456 -keypass 123456 -dname "CN=Pagi, OU=Pagi, O=Pagi, L=Mwanza, ST=Mwanza, C=TZ"
          echo "storePassword=123456" > android/key.properties
          echo "keyPassword=123456" >> android/key.properties
          echo "keyAlias=upload" >> android/key.properties
          echo "storeFile=upload-keystore.jks" >> android/key.properties

      - name: Build AAB
        run: flutter build appbundle --release

      - name: Upload AAB
        uses: actions/upload-artifact@v4
        with:
          name: pagi-aab
          path: build/app/outputs/bundle/release/app-release.aab
