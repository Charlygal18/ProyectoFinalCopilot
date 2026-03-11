# NewsService para iOS - Documentación

## 📱 ¿Qué es NewsService?

NewsService es un servicio completo para consumir la API de NewsAPI desde aplicaciones iOS/macOS usando Swift. Implementa:

✅ **Async/await** para operaciones asincrónicas
✅ **URLSession** para peticiones de red
✅ **Decodable** para parsing automático de JSON
✅ **Finalizaciones en línea (inline closures)** para procesar datos
✅ **Actor** para thread-safety
✅ **Cache inteligente** para reducir peticiones
✅ **Manejo robusto de errores**

## 📁 Archivos incluidos

### 1. **NewsService.swift** - Servicio principal
Contiene:
- `NewsSource` - Modelo de fuente
- `NewsArticle` - Modelo de artículo
- `NewsAPIResponse` - Respuesta de la API
- `NewsServiceError` - Errores personalizados
- `NewsService` - Clase actor con métodos async/await

### 2. **NewsViewModel.swift** - ViewModel para SwiftUI
Contiene:
- `NewsViewModel` - Gestiona estado de UI
- Ejemplos de SwiftUI (comentados)

### 3. **NetworkExtensions.swift** - Extensiones de utilidad
Contiene:
- `NetworkLogger` - Logging de peticiones/respuestas
- Extensiones de `URLSession`
- Extensiones de `Date` para ISO8601
- Extensiones de `String`

### 4. **NewsServiceTests.swift** - Suite de pruebas
Contiene:
- `NewsServiceTests` - Pruebas unitarias
- Ejemplos de uso

## 🏗️ Arquitectura

```
NewsService (actor)
├── Models
│   ├── NewsSource
│   ├── NewsArticle (Decodable, Identifiable)
│   └── NewsAPIResponse (Decodable)
├── Error Handling
│   └── NewsServiceError (LocalizedError)
├── Public Methods (async/await)
│   ├── fetchTopHeadlines()
│   ├── searchNews()
│   └── fetchNews()
└── Private Methods
    ├── performRequest() [Acepta closure para decoding]
    └── isCacheValid()
```

## 🔑 Características principales

### 1. Async/Await
```swift
let articles = try await newsService.fetchTopHeadlines(country: "us")
```

### 2. Finalizaciones en línea (Inline Closures)
```swift
// La finalización se define inline para procesar datos
try await performRequest(endpoint: endpoint, queryItems: items) { data in
    try JSONDecoder().decode(NewsAPIResponse.self, from: data).articles
}
```

### 3. Models con Decodable
```swift
struct NewsArticle: Decodable, Identifiable {
    let id: String
    let title: String
    let description: String?
    let url: String
    // ...
}
```

### 4. Thread-Safe con Actor
```swift
actor NewsService {
    // Automaticamente thread-safe
}
```

### 5. Cache inteligente
```swift
// Vuelve a usar cache si es válido (5 minutos por defecto)
let articles = try await newsService.fetchTopHeadlines(useCache: true)
```

## 📖 Ejemplos de uso

### Ejemplo 1: Obtener titulares principales
```swift
@MainActor
class MyViewController: UIViewController {
    let newsService = NewsService(apiKey: "YOUR_API_KEY")
    
    func loadNews() {
        Task {
            do {
                let articles = try await newsService.fetchTopHeadlines(country: "us")
                print("Tienes \(articles.count) titulares")
                
                // Usar los artículos en UI
                DispatchQueue.main.async {
                    self.updateUI(with: articles)
                }
            } catch {
                print("Error: \(error.localizedDescription)")
            }
        }
    }
}
```

### Ejemplo 2: Buscar noticias
```swift
Task {
    do {
        let searchResults = try await newsService.searchNews(
            query: "Apple",
            language: "en"
        )
        
        searchResults.forEach { article in
            print("\(article.title) - \(article.source.name)")
        }
    } catch {
        print("Error en búsqueda: \(error.localizedDescription)")
    }
}
```

### Ejemplo 3: Con SwiftUI
```swift
struct NewsListView: View {
    @StateObject private var viewModel = NewsViewModel()
    
    var body: some View {
        ZStack {
            if viewModel.isLoading {
                ProgressView()
            } else {
                List(viewModel.articles) { article in
                    VStack(alignment: .leading) {
                        Text(article.title).font(.headline)
                        Text(article.description ?? "").font(.caption)
                        Text(article.source.name).font(.caption2)
                    }
                }
            }
        }
        .onAppear {
            viewModel.loadTopHeadlines()
        }
    }
}
```

### Ejemplo 4: Búsqueda avanzada
```swift
Task {
    do {
        let advancedSearch = try await newsService.fetchNews(
            query: "technology",
            from: "2024-03-01",
            to: "2024-03-11",
            sortBy: "publishedAt",
            language: "en",
            pageSize: 50,
            page: 1
        )
        
        print("Encontrados \(advancedSearch.count) artículos")
    } catch {
        print("Error: \(error)")
    }
}
```

## 🎯 Finalizaciones en línea

El patrón de finalización en línea se usa en el método `performRequest`:

```swift
private func performRequest<T>(
    endpoint: String,
    queryItems: [URLQueryItem],
    decoder: @escaping (Data) throws -> T  // ← Closure como parámetro
) async throws -> T {
    // ... petición HTTP ...
    
    // La finalización procesará los datos
    let result = try decoder(data)  // ← Se ejecuta la closure
    return result
}
```

Uso:
```swift
try await performRequest(endpoint: endpoint, queryItems: items) { data in
    // Esta finalización procesa los datos
    try JSONDecoder().decode(NewsAPIResponse.self, from: data).articles
}
```

## 📊 Modelos Decodable

### NewsArticle
```swift
struct NewsArticle: Decodable, Identifiable {
    let id: String                    // Único
    let source: NewsSource            // Fuente
    let author: String?               // Autor
    let title: String                 // Título
    let description: String?          // Descripción
    let url: String                   // URL del artículo
    let urlToImage: String?           // URL de imagen
    let publishedAt: String            // Fecha ISO8601
    let content: String?              // Contenido completo
}
```

## 🚀 Configuración

### 1. Obtener API Key
```
https://newsapi.org/register
```

### 2. Inicializar el servicio
```swift
let newsService = NewsService(apiKey: "YOUR_API_KEY")
```

### 3. Para debug
```swift
let debugSession = URLSession.debugSession
let newsService = NewsService(apiKey: "YOUR_API_KEY", session: debugSession)
```

## 🧪 Pruebas

Ejecutar suite de pruebas:
```swift
Task {
    let tests = NewsServiceTests(apiKey: "YOUR_API_KEY")
    await tests.runAllTests()
}
```

Pruebas individuales:
```swift
await tests.testFetchTopHeadlines()
await tests.testSearchNews()
await tests.testCaching()
await tests.testErrorHandling()
```

## ⚠️ Manejo de errores

```swift
do {
    let articles = try await newsService.fetchTopHeadlines()
} catch {
    if let newsError = error as? NewsServiceError {
        switch newsError {
        case .invalidURL:
            print("URL inválida")
        case .networkError(let urlError):
            print("Error de red: \(urlError)")
        case .decodingError(let decodingError):
            print("Error al decodificar: \(decodingError)")
        case .apiError(let message):
            print("Error de API: \(message)")
        case .invalidResponse:
            print("Respuesta inválida")
        case .unknownError(let error):
            print("Error desconocido: \(error)")
        }
    }
}
```

## 🔄 Cache

El servicio incluye cache automático:

```swift
// Primera llamada (petición real)
let articles1 = try await newsService.fetchTopHeadlines(useCache: true)

// Segunda llamada (usado cache si < 5 min)
let articles2 = try await newsService.fetchTopHeadlines(useCache: true)

// Limpiar cache
newsService.clearCache()

// Sin cache
let articles3 = try await newsService.fetchTopHeadlines(useCache: false)
```

## 📋 Requisitos

- iOS 13.0+
- Swift 5.5+ (async/await)
- macOS 12+
- tvOS 15+
- watchOS 8+

## 📚 Recursos

- [NewsAPI Documentation](https://newsapi.org/docs)
- [URLSession Documentation](https://developer.apple.com/documentation/foundation/urlsession)
- [Async/Await in Swift](https://developer.apple.com/videos/play/wwdc2021/10195/)
- [Decodable Protocol](https://developer.apple.com/documentation/swift/decodable)

---

**¡Listo para usar NewsService en tu app iOS!** 🎉
