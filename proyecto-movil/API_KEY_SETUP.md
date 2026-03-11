## 🔑 CONFIGURACIÓN DE API KEY - Paso a paso

### ¿Dónde está el archivo?

```
proyecto-movil/
└── app/src/main/kotlin/
    └── com/ejemplo/proyectomovil/
        └── data/remote/
            └── ApiClient.kt   ← AQUÍ
```

### ¿Qué debo cambiar?

**Busca esta línea:**

```kotlin
const val NEWS_API_KEY = "YOUR_NEWS_API_KEY_HERE"
```

**Cámbiala a:**

```kotlin
const val NEWS_API_KEY = "tu_api_key_real_aqui"
```

### Ejemplo completo del archivo ApiClient.kt:

```kotlin
package com.ejemplo.proyectomovil.data.remote

import retrofit2.Retrofit
import retrofit2.converter.gson.GsonConverterFactory

/**
 * Objeto singleton para la configuración de Retrofit
 */
object ApiClient {
    
    // URL base de NewsAPI
    private const val BASE_URL = "https://newsapi.org/"
    
    // Tu API key de NewsAPI (Obtén la tuya en https://newsapi.org/register)
    const val NEWS_API_KEY = "tu_api_key_aqui"  ← REEMPLAZA ESTO
    
    private val retrofit: Retrofit = Retrofit.Builder()
        .baseUrl(BASE_URL)
        .addConverterFactory(GsonConverterFactory.create())
        .build()
    
    val newsApiService: NewsApiService = retrofit.create(NewsApiService::class.java)
}
```

### ¿Dónde obtengo una API Key?

1. Ve a: https://newsapi.org/register
2. Rellena el formulario (nombre, email, contraseña)
3. Verifica tu email (revisa spam si no la ves)
4. Inicia sesión
5. Copia tu API Key de la página de Dashboard
6. Pégala en el código arriba

**La API Key se ve así:** `a1b2c3d4e5f6g7h8i9j0k1l2m3n4o5p6`

### Verificar que esté configurada:

1. Abre el archivo ApiClient.kt
2. Busca la línea con NEWS_API_KEY
3. Asegúrate que NO dice "YOUR_NEWS_API_KEY_HERE"

### ¡Listo! 

Ahora puedes ejecutar la app. La API Key se usará automáticamente en las llamadas a NewsAPI.

---

**¿Problemas?**
- Si ves "401 Unauthorized" en los logs → API Key incorrecta
- Si ves "0 articles" → API Key válida pero sin datos
- Si dice "YOUR_NEWS_API_KEY_HERE" → Olvidaste cambiarla 😊
