# Instrucciones para configurar NewsAPI

## 📰 ¿Qué es NewsAPI?

NewsAPI es una API REST gratuita que proporciona acceso a artículos de noticias de cientos de fuentes principales.

**Sitio web:** https://newsapi.org/

## 🔑 Obtener API Key

1. Ve a https://newsapi.org/
2. Haz clic en "Get started" o "Sign up"
3. Completa el formulario de registro
4. Confirma tu email
5. Recibirás una API key gratuita

## ⚙️ Configurar en el proyecto

### Opción 1: En ApiClient.kt (Desarrollo)

Edita el archivo `ApiClient.kt`:

```kotlin
object ApiClient {
    const val NEWS_API_KEY = "TU_API_KEY_AQUI"
    // ...
}
```

### Opción 2: En BuildConfig (Recomendado)

En `app/build.gradle.kts`:

```gradle
android {
    defaultConfig {
        // ...
        buildConfigField "String", "NEWS_API_KEY", "\"TU_API_KEY_AQUI\""
    }
}
```

Luego en `ApiClient.kt`:

```kotlin
const val NEWS_API_KEY = BuildConfig.NEWS_API_KEY
```

### Opción 3: Desde variables de entorno (Producción)

Guardalo en `local.properties` y léelo desde allí.

## 📡 Endpoints disponibles

### Top Headlines
```kotlin
val response = ApiClient.newsApiService.getTopHeadlines(
    country = "us",  // "us", "es", "ar", "fr", etc.
    apiKey = ApiClient.NEWS_API_KEY
)
```

### Everything (Búsqueda)
```kotlin
val response = ApiClient.newsApiService.searchNews(
    q = "tecnología",
    sortBy = "publishedAt",
    apiKey = ApiClient.NEWS_API_KEY
)
```

### Parámetros avanzados
```kotlin
val response = ApiClient.newsApiService.getNews(
    query = "bitcoin",
    from = "2024-03-01",  // Formato: YYYY-MM-DD
    to = "2024-03-11",
    language = "es",
    pageSize = 100,
    page = 1,
    apiKey = ApiClient.NEWS_API_KEY
)
```

## 📋 Lenguajes soportados

- `ar` - Arabic
- `de` - German
- `en` - English
- `es` - Spanish
- `fr` - French
- `he` - Hebrew
- `it` - Italian
- `nl` - Dutch
- `no` - Norwegian
- `pt` - Portuguese
- `ru` - Russian
- `sv` - Swedish
- `ud` - Urdu
- `zh` - Chinese

## 🌍 Códigos de país

- `ae` - United Arab Emirates
- `ar` - Argentina
- `at` - Austria
- `au` - Australia
- `be` - Belgium
- `bg` - Bulgaria
- `br` - Brazil
- `by` - Belarus
- `ca` - Canada
- `ch` - Switzerland
- `cn` - China
- `co` - Colombia
- `cu` - Cuba
- `cz` - Czechia
- `de` - Germany
- `eg` - Egypt
- `fr` - France
- `gb` - United Kingdom
- `gr` - Greece
- `hk` - Hong Kong
- `hu` - Hungary
- `id` - Indonesia
- `ie` - Ireland
- `il` - Israel
- `in` - India
- `it` - Italy
- `jp` - Japan
- `kr` - South Korea
- `lt` - Lithuania
- `lv` - Latvia
- `ma` - Morocco
- `mx` - Mexico
- `my` - Malaysia
- `ng` - Nigeria
- `nl` - Netherlands
- `no` - Norway
- `nz` - New Zealand
- `ph` - Philippines
- `pl` - Poland
- `pt` - Portugal
- `ro` - Romania
- `rs` - Serbia
- `ru` - Russia
- `sa` - Saudi Arabia
- `se` - Sweden
- `sg` - Singapore
- `si` - Slovenia
- `sk` - Slovakia
- `th` - Thailand
- `tr` - Turkey
- `tw` - Taiwan
- `ua` - Ukraine
- `us` - United States
- `ve` - Venezuela
- `za` - South Africa

## 📊 Estructura de la respuesta

```json
{
  "status": "ok",
  "totalResults": 38,
  "articles": [
    {
      "source": {
        "id": null,
        "name": "BBC News"
      },
      "author": "John Smith",
      "title": "Article Title",
      "description": "Article description...",
      "url": "https://example.com/article",
      "urlToImage": "https://example.com/image.jpg",
      "publishedAt": "2024-03-11T15:30:00Z",
      "content": "Full article content..."
    }
  ]
}
```

## ✅ Prueba la API

1. Configura tu API key en `ApiClient.kt`
2. Ejecuta la aplicación
3. Haz clic en "Ver Noticias"
4. Deberías ver la lista de noticias

## 🐛 Solución de problemas

### Error 401 Unauthorized
- La API key es inválida o no está configurada
- Asegúrate de copiar la clave completa sin espacios

### Error 429 Too Many Requests
- Has excedido el límite de requests (100 por día en plan gratis)
- Espera o actualiza a un plan de pago

### Error 426 Unable to Parse Request
- Los parámetros no son válidos
- Verifica: país, idioma, formato de fechas

## 📖 Documentación oficial

https://newsapi.org/docs

## 💰 Límites del plan gratis

- 100 requests por día
- Máximo 1 mes de histórico
- No hay soporte prioritario

---

**¡Listo para usar NewsAPI en tu aplicación!**
