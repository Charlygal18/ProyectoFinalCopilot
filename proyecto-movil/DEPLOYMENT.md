# Documentación de despliegue

## 🔨 Compilación

### Debug Build
```bash
./gradlew assembleDebug
```
Genera: `app/build/outputs/apk/debug/app-debug.apk`

### Release Build
```bash
./gradlew assembleRelease
```
Genera: `app/build/outputs/apk/release/app-release.apk`

## 📱 Instalación en dispositivo

### Automatizada
```bash
./gradlew installDebug
./gradlew installRelease
```

### Manual
```bash
adb install app/build/outputs/apk/debug/app-debug.apk
```

## 🧪 Testing

### Unit Tests
```bash
./gradlew test
```

### Instrumented Tests
```bash
./gradlew connectedAndroidTest
```

## 📊 Coverage de Tests
```bash
./gradlew testDebugUnitTest --coverage
```

## 🔐 Firma de APK (Release)

### Generar keystore
```bash
keytool -genkey -v -keystore release.keystore -keyalg RSA -keysize 2048 -validity 10000 -alias key
```

### Firmar APK
```bash
jarsigner -verbose -sigalg SHA1withRSA -digestalg SHA1 \
  -keystore release.keystore \
  app/build/outputs/apk/release/app-release-unsigned.apk \
  key
```

### Alinear APK
```bash
zipalign -v 4 app-release-unsigned.apk app-release.apk
```

## ⚙️ Configuración de Gradle

### Versiones que puedes cambiar en `app/build.gradle.kts`:

```kotlin
android {
    compileSdk = 34          // API level actual
    defaultConfig {
        minSdk = 24          // API level mínimo
        targetSdk = 34       // API level objetivo
        versionCode = 1      // Incrementar cada release
        versionName = "1.0"  // Versión legible
    }
}
```

## 📈 Incremento de versión

Para cada nueva versión:
1. Incrementa `versionCode` en 1
2. Actualiza `versionName` (ej: "1.0" → "1.1")

## 🎯 Bundle de Google Play

```bash
./gradlew bundleRelease
```
Genera: `app/build/outputs/bundle/release/app-release.aab`

---

Para más información, consulta la [documentación oficial de Android](https://developer.android.com/studio/publish).
