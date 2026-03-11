## ⚡ Quick Start - Pasos rápidos para ejecutar

### Paso 1: Obtener API Key (2 minutos)

Ve a https://newsapi.org/register y regístrate. Copia tu API key.

### Paso 2: Configurar API Key

**Archivo a editar:**
```
app/src/main/kotlin/com/ejemplo/proyectomovil/data/remote/ApiClient.kt
```

**Busca esta línea:**
```kotlin
const val NEWS_API_KEY = "YOUR_NEWS_API_KEY_HERE"
```

**Reemplázala con:**
```kotlin
const val NEWS_API_KEY = "tu_api_key_aqui"
```

Ejemplo:
```kotlin
const val NEWS_API_KEY = "a1b2c3d4e5f6g7h8i9j0k1l2m3n4o5p6"
```

### Paso 3: Ejecutar

**En Android Studio:**
1. Click en "Sync Now" si lo pide
2. Presiona Shift + F10 (o Run button)
3. Selecciona un emulador/dispositivo
4. Espera a que la app inicie

**Desde línea de comandos:**
```bash
cd proyecto-movil
./gradlew build
./gradlew installDebug
```

### Paso 4: Ver en la app

- La app muestra un indicador de carga
- Espera ~3-5 segundos
- Verás titulares de noticias

### Si algo falla:

1. ✓ ¿API key está bien pegada?
2. ✓ ¿Tienes conexión a internet?
3. ✓ ✓ Abre Logcat (Android Studio) y busca errores
4. Revisa la sección "Troubleshooting" en el README.md

---

**¡Listo!** La app debe ejecutarse con una pantalla mostrando noticias. 🎉
