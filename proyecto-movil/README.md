# 📱 Proyecto Móvil - News App

Una aplicación Android moderna que consume la API de NewsAPI para mostrar titulares de noticias en tiempo real. La app implementa el patrón MVVM con arquitectura limpia y manejo reactivo del estado de la UI.

## 🎯 Características principales

✅ **Single Screen App** - Interfaz simplificada con una única pantalla
✅ **Loading Indicator** - Indicador de progreso mientras se obtienen datos
✅ **NewsAPI Integration** - Consume API pública de noticias en tiempo real  
✅ **Reactive UI** - Manejo automático y reactivo del estado de la UI
✅ **Error Handling** - Gestión elegante de errores con mensajes al usuario
✅ **Modern Architecture** - MVVM + Repository Pattern + Clean Architecture
✅ **Material Design 3** - Interfaz moderna con Material Design

## 📋 Requisitos

- **Android Studio** (versión Flamingo o superior)
- **Android SDK** 24 (mínimo), target 34
- **Kotlin** 1.9.0+
- **JDK** 11+
- **NewsAPI Key** (gratuita, obtenerla en https://newsapi.org/register)

## 🚀 Cómo ejecutar

### 1️⃣ Obtener API Key

1. Ve a [https://newsapi.org/register](https://newsapi.org/register)
2. Regístrate con tu correo (es gratis)
3. Copia tu API key de la página de dashboard

### 2️⃣ Configurar la API Key

Abre el archivo:
```
app/src/main/kotlin/com/ejemplo/proyectomovil/data/remote/ApiClient.kt
```

Reemplaza:
```kotlin
const val NEWS_API_KEY = "YOUR_NEWS_API_KEY_HERE"
```

Con tu API key:
```kotlin
const val NEWS_API_KEY = "tu_api_key_aqui"
```

**⚠️ Nota:** En producción, la API key debería guardarse de forma segura (BuildConfig, local.properties, etc.)

### 3️⃣ Ejecutar la aplicación

#### Opción A: Android Studio
```bash
1. Abre el proyecto en Android Studio
2. Sincroniza Gradle (Build → Make Project)
3. Conecta un dispositivo o abre un emulador
4. Presiona Run (Shift + F10)
```

#### Opción B: Línea de comandos
```bash
cd proyecto-movil

# Compilar
./gradlew build

# Ejecutar en emulador/dispositivo
./gradlew installDebug
```

### 4️⃣ Probar la app

1. La app se abrirá mostrando un indicador de carga
2. Espera a que se carguen los titulares
3. Verás una lista de noticias con:
   - Título del artículo
   - Descripción
   - Fuente de la noticia
   - Fecha de publicación

## 📂 Estructura del Proyecto

```
proyecto-movil/
├── app/
│   └── src/
│       └── main/
│           ├── kotlin/
│           │   └── com/ejemplo/proyectomovil/
│           │       ├── ui/
│           │       │   ├── news/
│           │       │   │   ├── NewsActivity.kt      # Activity principal (una pantalla)
│           │       │   │   └── NewsViewModel.kt     # ViewModel (State Management)
│           │       │   ├── adapter/
│           │       │   │   └── NewsAdapter.kt       # RecyclerView Adapter
│           │       │   └── base/
│           │       │       ├── BaseActivity.kt      # Base para Activities
│           │       │       └── BaseViewModel.kt     # Base para ViewModels
│           │       ├── data/
│           │       │   ├── model/
│           │       │   │   └── Article.kt           # Modelos de datos
│           │       │   └── remote/
│           │       │       ├── ApiClient.kt         # Configuración Retrofit
│           │       │       ├── NewsApiService.kt    # API Endpoints
│           │       │       └── Interceptors.kt      # HTTP Interceptors
│           │       ├── domain/
│           │       │   └── repository/
│           │       │       └── NewsRepository.kt    # Repository Pattern
│           │       ├── utils/
│           │       │   └── Logger.kt                # Logging utilities
│           │       └── BaseApplication.kt           # Application class
│           ├── res/
│           │   ├── layout/
│           │   │   ├── activity_news.xml            # Layout principal
│           │   │   └── item_news.xml                # Layout de cada item
│           │   ├── values/
│           │   │   ├── colors.xml                   # Colores
│           │   │   ├── strings.xml                  # Strings
│           │   │   └── dimensions.xml               # Dimensiones
│           │   └── xml/
│           └── AndroidManifest.xml
├── build.gradle.kts
├── settings.gradle.kts
└── README.md
```

## 🏗️ Arquitectura - MVVM

### Capas

```
┌─────────────────────────────────┐
│      UI LAYER (Presentation)    │
│   NewsActivity + NewsAdapter    │
│  - Observa StateFlow del VM     │
│  - Actualiza UI reactivamente   │
└────────────┬────────────────────┘
             │ (Observa)
┌────────────▼────────────────────┐
│ PRESENTATION LAYER (ViewModel)  │
│    NewsViewModel                │
│  - Coordina con Repository      │
│  - Expone StateFlow<State>      │
│  - Gestiona Coroutines          │
└────────────┬────────────────────┘
             │ (Llama)
┌────────────▼────────────────────┐
│  DOMAIN LAYER (Business Logic)  │
│    NewsRepository               │
│  - Abstrae la fuente de datos   │
│  - Lógica de transformación     │
└────────────┬────────────────────┘
             │
┌────────────▼────────────────────┐
│  DATA LAYER (Network)           │
│  NewsApiService + Retrofit      │
│  - Llamadas HTTP a NewsAPI      │
└─────────────────────────────────┘
```

### Flujo de datos

1. **Usuario interactúa** → Activity llama método del ViewModel
2. **ViewModel procesa** → Ejecuta lógica en viewModelScope
3. **Repository obtiene datos** → Llama al servicio de red (NewsService)
4. **Red responde** → JSON se deserializa a objetos Kotlin
5. **ViewModel actualiza estado** → StateFlow emite nuevos valores
6. **Activity observa** → Recibe cambios automáticamente
7. **UI se actualiza** → RecyclerView muestra nuevos datos

## 🔧 Tecnologías

| Componente | Tecnología | Versión |
|-----------|-----------|---------|
| Lenguaje | Kotlin | 1.9.0+ |
| Framework | Android | API 24+ (target 34) |
| UI Framework | AndroidX/Material Design 3 | Latest |
| Red | Retrofit | 2.10.0 |
| JSON | Gson | 2.10.1 |
| Async | Coroutines | 1.7.3 |
| State Management | StateFlow | Latest |
| Architecture | ViewModel/LiveData | Latest |

## 📊 Estados de la UI

La app maneja 4 estados principales:

### 1. **Loading** 🔄
```
Indicador de carga circular
Esperando respuesta de la API
```

### 2. **Success** ✅
```
Lista de noticias mostrada
Usuario puede ver títulos, descripciones, fuentes y fechas
```

### 3. **Error** ❌
```
Mensaje de error visible
Explica qué salió mal (sin conexión, API error, etc)
```

### 4. **Empty** 📭
```
No hay noticias disponibles
(Raro, pero se maneja gracefully)
```

## 🔗 NewsAPI - Configuración

### Endpoint usado

```
GET https://newsapi.org/v2/top-headlines
Parameters:
  - country: "us" (por defecto)
  - apiKey: [TU_API_KEY]
  - pageSize: 20
```

### Respuesta esperada

```json
{
  "status": "ok",
  "totalResults": 38,
  "articles": [
    {
      "source": { "id": "bbc-news", "name": "BBC News" },
      "author": "John Doe",
      "title": "Headline here",
      "description": "Description here",
      "url": "https://example.com/article",
      "urlToImage": "https://example.com/image.jpg",
      "publishedAt": "2024-03-11T10:30:00Z",
      "content": "Full content here..."
    }
  ]
}
```

## 🧪 Debugging

### Ver logs en Logcat

```bash
# Desde Android Studio:
View → Tool Windows → Logcat

# O desde terminal:
adb logcat | grep "NewsApp"
```

### Logs de la app

```kotlin
Logger.d(TAG, "Mensaje de debug")
Logger.e(TAG, "Mensaje de error")
```

## ⚡ Performance

- Carga máximo 20 artículos por solicitud
- Datos en memoria (no persisten)
- Requests asincrónicas (no bloquean UI)
- RecyclerView optimizado

## 📝 Límites de NewsAPI

- **Plan Gratuito**: 100 requests/día
- **Rate limit**: 1 request/segundo
- **Países soportados**: US, GB, DE, FR, etc.

## 🐛 Troubleshooting

| Problema | Solución |
|----------|----------|
| "Connection refused" | Verifica conexión a internet |
| "401 Unauthorized" | Verifica API key en ApiClient.kt |
| "No articles found" | Cambia país: `loadTopHeadlines(country = "es")` |
| App se congela | Asegúrate API key es válida |

## 📚 Recursos

- [NewsAPI Documentation](https://newsapi.org/docs)
- [Android Architecture Components](https://developer.android.com/guide/architecture)
- [Kotlin Coroutines](https://kotlinlang.org/docs/coroutines-overview.html)
- [Material Design 3](https://m3.material.io/)
- [Retrofit Documentation](https://square.github.io/retrofit/)

## 📄 Licencia

Proyecto educativo de ejemplo. Úsalo libremente para aprender Android.

## ✨ Características futuras

- [ ] Búsqueda de noticias por palabra clave
- [ ] Filtro por país
- [ ] Detalle ampliado de artículos
- [ ] Pull-to-refresh
- [ ] Caché local con Room Database
- [ ] Notificaciones push

---

**Hecho con ❤️ usando Kotlin y Android**

**¿Problemas?** Revisa los logs en Logcat o la sección Troubleshooting.
