# Quick Start - Instalación Rápida

## ⚡ 5 minutos para empezar

### Paso 1: Requisitos
- Android Studio Flamingo o superior
- Android SDK 34 instalado
- Kotlin plugin actualizado

### Paso 2: Abrir el proyecto

1. Abre Android Studio
2. Selecciona **File → Open**
3. Navega a `ProyectoFinalCopilot/proyecto-movil`
4. Abre el proyecto
5. Espera a que Gradle sincronice (puede tardar 2-3 minutos)

### Paso 3: Ejecutar la aplicación

1. Crea un dispositivo virtual:
   - **Tools → Device Manager → Create Device**
   - Elige Pixel 5 con API 34
   - Haz clic en Play para iniciarlo

2. En Android Studio:
   - Presiona **Shift + F10** o
   - Selecciona **Run → Run 'app'**

3. ¡Verás la aplicación en el emulador! 🎉

## 📝 Cambios iniciales recomendados

### 1. Cambiar el paquete
```kotlin
// En app/build.gradle.kts
android {
    namespace = "com.tudominio.tuapp"  // Cambiar esto
    defaultConfig {
        applicationId = "com.tudominio.tuapp"  // Y esto
    }
}
```

### 2. Cambiar el nombre de la app
```xml
<!-- En app/src/main/res/values/strings.xml -->
<string name="app_name">Mi Aplicación</string>
```

### 3. Cambiar el icono
Coloca tu icono PNG en `app/src/main/res/drawable/`

## 🔧 Estructura base lista para:

✅ Crear new Activities
✅ Añadir Fragments
✅ Conectar APIs
✅ Usar coroutines
✅ Almacenar datos locales
✅ Testing automático

## #️⃣ Archivos importantes

| Archivo | Propósito |
|---------|----------|
| `build.gradle.kts` | Dependencias y configuración |
| `AndroidManifest.xml` | Configuración de la app |
| `MainActivity.kt` | Activity principal |
| `strings.xml` | Textos de la aplicación |
| `colors.xml` | Palette de colores |
| `activity_main.xml` | Layout principal |

## 📚 Documentación incluida

- **README.md** - Descripción general del proyecto
- **ESTRUCTURA.md** - Organización del código
- **GUIA_DESARROLLO.md** - Guide detallada de desarrollo
- **DEPLOYMENT.md** - Cómo compilar y distribuir
- **QUICKSTART.md** - Este archivo

## ❌ Si algo no funciona

### Gradle sync falla
```bash
# En terminal dentro del proyecto
./gradlew clean
./gradlew sync
```

### El emulador no inicia
- Ve a **Tools → Device Manager**
- Selecciona el device y presiona el botón Play
- Espera a que cargue completamente

### Errores de dependencias
- Click derecho en el proyecto
- **Gradle → Refresh Dependencies**

## 🚀 Próximos pasos

1. Leer [ESTRUCTURA.md](ESTRUCTURA.md) - Entender la organización
2. Leer [GUIA_DESARROLLO.md](GUIA_DESARROLLO.md) - Aprender a desarrollar
3. Crear tu primer modelo en `domain/model/`
4. Crear tu primer activity personalizado
5. Conectar a una API

## 💡 Tips

- Usa `Alt + Enter` en Android Studio para auto-fix de errores
- Presiona `Ctrl + Shift + F` para formatear código
- Usa `Ctrl + /` para comentar/descomentar líneas
- Los tests están en `src/test/` y `src/androidTest/`

## 📞 Recursos rápidos

- [Android Docs](https://developer.android.com)
- [Kotlin Docs](https://kotlinlang.org/docs)
- [Android Studio Manual](https://developer.android.com/studio)
- [Material Design](https://material.io)

---

**¡Listo para empezar! Buena suerte con tu app 🚀**
