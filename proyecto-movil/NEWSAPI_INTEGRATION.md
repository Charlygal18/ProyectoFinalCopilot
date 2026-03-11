# Integración con NewsAPI - Documentación

## 📰 Resumen

Se ha configurado la aplicación para consumir datos de **NewsAPI**, una API REST que proporciona acceso a miles de artículos de noticias actuales.

## 📁 Archivos creados/actualizados

### 1. **Article.kt** - El modelo principal
Contiene las clases de datos:
- `Source` - Información de la fuente de noticias
- `Article` - Modelo de un artículo de noticia
- `NewsApiResponse` - Respuesta completa de la API

### 2. **NewsApiService.kt** - Interfaz de Retrofit
Define los endpoints disponibles en NewsAPI:
- `getTopHeadlines()` - Obtiene titulares principales
- `searchNews()` - Busca por palabra clave
- `getNews()` - Obtiene noticias con parámetros avanzados

### 3. **ApiClient.kt** - Configuración de Retrofit
Configura la URL base y crea la instancia del servicio:
```kotlin
const val NEWS_API_KEY = "YOUR_NEWS_API_KEY_HERE"
val newsApiService: NewsApiService  // Instancia del servicio
```

### 4. **sample_news_api_response.json**
Archivo de ejemplo con una respuesta JSON real de NewsAPI que contiene **10 artículos de ejemplo** con:
- Título
- Descripción
- Autor
- Fuente
- URL
- Imagen
- Fecha de publicación
- Contenido completo

### 5. **NewsApiService.kt**
Actualizado con:
- Integración real con NewsAPI
- Métodos para obtener noticias

### 6. **NewsActivity.kt**
Actualizado para:
- Llamar a la API de NewsAPI
- Manejar errores
- Mostrar datos de prueba en caso de fallo

### 7. **NewsAdapter.kt**
Actualizado para usar el modelo `Article` en lugar de `NewsItem`

## 📊 Estructura de datos - Article

```kotlin
data class Article(
    val source: Source,              // { id: String?, name: String }
    val author: String?,             // Autor del artículo
    val title: String,               // Título principal
    val description: String?,        // Descripción corta
    val url: String,                 // URL del artículo
    val urlToImage: String?,         // URL de la imagen
    val publishedAt: String,         // Fecha de publicación (ISO 8601)
    val content: String?             // Contenido completo
)
```

## 🔑 API Key

Para usar la API necesitas:

1. **Registrarse en:** https://newsapi.org/
2. **Obtener API Key gratuita**
3. **Configurar en ApiClient.kt:**
   ```kotlin
   const val NEWS_API_KEY = "tu_api_key_aqui"
   ```

## 📡 Ejemplo de uso

```kotlin
// Obtener titulares principales de EE.UU.
val response = ApiClient.newsApiService.getTopHeadlines(
    country = "us",
    apiKey = ApiClient.NEWS_API_KEY
)

// Respuesta
if (response.status == "ok") {
    val articles = response.articles  // List<Article>
    articles.forEach { article ->
        println("${article.title} - ${article.source.name}")
    }
}
```

## 🌐 Códigos de país soportados

- `us` - Estados Unidos
- `es` - España  
- `ar` - Argentina
- `fr` - Francia
- `de` - Alemania
- `gb` - Reino Unido
- Y muchos más...

## 📝 Ejemplo JSON (del archivo sample_news_api_response.json)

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
      "title": "Breakthrough in AI reshapes technology landscape",
      "description": "Researchers announce major breakthrough in AI...",
      "url": "https://www.bbc.com/news/...",
      "urlToImage": "https://ichef.bbci.co.uk/...",
      "publishedAt": "2024-03-11T15:30:00Z",
      "content": "Scientists at leading research institutions..."
    }
  ]
}
```

## ✅ Pasos para usar

1. **Registrarse en NewsAPI:**
   ```
   https://newsapi.org/register
   ```

2. **Copiar API Key**

3. **Configurar en el proyecto:**
   - Abre `ApiClient.kt`
   - Reemplaza `YOUR_NEWS_API_KEY_HERE` con tu clave

4. **Ejecutar la app:**
   - Presiona "Ver Noticias" en la pantalla principal
   - La lista debe mostrar las noticias reales de NewsAPI

5. **Si hay error:**
   - La app mostrará automáticamente datos de prueba
   - Verifica que la API key sea correcta
   - Consul la documentación de NewsAPI

## 🚀 Características adicionales

### Buscar por palabra clave
```kotlin
val response = ApiClient.newsApiService.searchNews(
    q = "inteligencia artificial",
    apiKey = ApiClient.NEWS_API_KEY
)
```

### Buscar en rango de fechas
```kotlin
val response = ApiClient.newsApiService.getNews(
    query = "bitcoin",
    from = "2024-03-01",
    to = "2024-03-11",
    language = "es",
    apiKey = ApiClient.NEWS_API_KEY
)
```

### Parámetros disponibles
- `q` o `query` - Palabra clave
- `country` - Código de país
- `language` - Código de idioma
- `from` / `to` - Rango de fechas (YYYY-MM-DD)
- `sortBy` - "publishedAt", "relevancy", "popularity"
- `pageSize` - Cantidad de resultados (1-100)
- `page` - Número de página

## 📋 Límites del plan gratuito

- 100 requests por día
- 1 mes de histórico máximo
- Resolución de datos de 15 minutos

## 🔗 Documentación oficial

- **NewsAPI Docs:** https://newsapi.org/docs
- **Endpoints:** https://newsapi.org/docs/endpoints
- **Errores:** https://newsapi.org/docs/errors

## 📱 Prueba en la app

Después de configurar la API key:
1. Abre la app
2. Presiona "Ver Noticias"
3. Verás una lista de **10 artículos reales** de NewsAPI
4. Cada uno muestra: título, descripción, fuente y fecha
5. Puedes hacer clic en cualquier noticia

---

¡La integración está lista para usar! 🎉
