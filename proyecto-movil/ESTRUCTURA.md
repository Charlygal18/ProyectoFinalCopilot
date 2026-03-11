# Estructura base de Proyecto Móvil - Kotlin/Android

## 📱 Características incluidas

- ✅ Gradle configurado con Kotlin DSL
- ✅ Kotlin 1.9.0
- ✅ AndroidX
- ✅ Material Design 3
- ✅ Coroutines
- ✅ Retrofit & Gson
- ✅ View Binding
- ✅ Testing (JUnit, Espresso)
- ✅ Base classes para Activity y ViewModel
- ✅ Utilities para Logging y SharedPreferences
- ✅ Manejo de resultados con sealed class

## 📂 Organización del código

```
app/src/main/kotlin/com/ejemplo/proyectomovil/
├── MainActivity.kt           # Activity principal
├── BaseApplication.kt        # Application class
├── data/
│   └── remote/
│       └── ApiClient.kt      # Configuración de Retrofit
├── domain/
│   └── model/
│       └── Result.kt         # Clase genérica para resultados
├── ui/
│   ├── base/
│   │   ├── BaseActivity.kt   # Activity base
│   │   └── BaseViewModel.kt  # ViewModel base
│   └── ...                   # Tus Activities/Fragments
└── utils/
    ├── Logger.kt             # Utilidad de logging
    └── PreferencesManager.kt # Manejo de SharedPreferences
```

## 🚀 Próximos pasos

1. **Actualizar el paquete**: Cambiar `com.ejemplo.proyectomovil` por tu paquete real
2. **Crear tus modelos**: Dentro de `domain/model/`
3. **Implementar repositorios**: Dentro de `data/` para acceso a datos
4. **Crear ViewModels**: Extender de `BaseViewModel`
5. **Crear tus Activities/Fragments**: Extender de `BaseActivity`
6. **Configurar tu API**: En `data/remote/ApiClient.kt`
7. **Añadir dependencias**: Según tus necesidades

## 🎨 Colores y temas

Los colores están definidos en `res/values/colors.xml` con Material Design 3:
- Color primario
- Color secundario
- Colores de error, fondo, superficie, etc.

## 📝 Archivos de configuración

- `build.gradle.kts` - Configuración de dependencias
- `gradle.properties` - Propiedades globales
- `proguard-rules.pro` - Reglas de ofuscación
- `AndroidManifest.xml` - Manifiesto de la aplicación

¡Feliz desarrollo! 🎉
