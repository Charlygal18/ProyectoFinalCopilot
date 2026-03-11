# Guía de integración - NewsService para iOS

## 📱 Inicio Rápido

### 1. Copiar los archivos
Copia estos archivos a tu proyecto Xcode:
- `NewsService.swift`
- `NewsViewModel.swift`
- `NetworkExtensions.swift`
- (Opcional) `NewsServiceTests.swift`
- (Opcional) `NewsServiceExamples.swift`

### 2. Importar en tu ViewController
```swift
import Foundation
import UIKit  // o SwiftUI
```

### 3. Obtener API Key
Regístrate en https://newsapi.org/ para obtener tu key gratuita

### 4. Inicializar el servicio
```swift
let newsService = NewsService(apiKey: "YOUR_API_KEY")
```

## 🎯 Conceptos clave

### Async/Await
Sintaxis moderna de Swift para manejar operaciones asincrónicas:

```swift
// Viejo (Closures)
func fetchNews(completion: @escaping (Result<[NewsArticle], Error>) -> Void) {
    // ...
}

// Nuevo (Async/Await)
func fetchNews() async throws -> [NewsArticle] {
    // ...
}
```

### Closures en línea (Inline)
Se usan para procesar datos dentro del método `performRequest`:

```swift
// El parámetro es un closure que procesa los datos
decoder: @escaping (Data) throws -> T

// Se invoca así:
let result = try decoder(data)

// Y se usa como:
try await performRequest(endpoint: ..., queryItems: ...) { data in
    try JSONDecoder().decode(NewsAPIResponse.self, from: data).articles
}
```

### Decodable Protocol
Permite deserializar JSON automáticamente:

```swift
struct NewsArticle: Decodable {
    let title: String
    let description: String?
    
    enum CodingKeys: String, CodingKey {
        case title
        case description
    }
}

// Usar:
let json = """{"title": "...", "description": "..."}"""
let article = try JSONDecoder().decode(NewsArticle.self, from: json.data(using: .utf8)!)
```

### Actor para Thread Safety
Automaticamente thread-safe:

```swift
actor NewsService {
    // Las propiedades están protegidas automáticamente
    private var cachedArticles: [NewsArticle] = []
}
```

## 🚀 Casos de uso

### Caso 1: UIViewController
```swift
class NewsViewController: UIViewController {
    
    private let newsService = NewsService(apiKey: "YOUR_KEY")
    
    override func viewDidLoad() {
        super.viewDidLoad()
        fetchNews()
    }
    
    private func fetchNews() {
        Task {
            do {
                let articles = try await newsService.fetchTopHeadlines(country: "us")
                
                // Actualizar UI en el thread principal
                DispatchQueue.main.async {
                    self.tableView.reloadData()
                }
            } catch {
                self.showError(error.localizedDescription)
            }
        }
    }
}
```

### Caso 2: SwiftUI (Recomendado)
```swift
import SwiftUI

struct NewsListView: View {
    @StateObject private var viewModel = NewsViewModel()
    
    var body: some View {
        NavigationView {
            ZStack {
                // Mostrar indicador de carga
                if viewModel.isLoading {
                    ProgressView()
                }
                // Mostrar lista si hay artículos
                else if !viewModel.articles.isEmpty {
                    List(viewModel.articles) { article in
                        VStack(alignment: .leading) {
                            Text(article.title).font(.headline)
                            Text(article.description ?? "").font(.caption)
                        }
                    }
                }
                // Mostrar error si lo hay
                else if let error = viewModel.errorMessage {
                    VStack {
                        Image(systemName: "exclamationmark.circle")
                        Text("Error: \(error)")
                    }
                }
            }
            .navigationTitle("Noticias")
            .onAppear {
                viewModel.loadTopHeadlines()
            }
        }
    }
}
```

### Caso 3: Peticiones concurrentes
```swift
let newsService = NewsService(apiKey: "YOUR_KEY")

// Realizar múltiples peticiones en paralelo
async let headlines = newsService.fetchTopHeadlines()
async let appleNews = newsService.searchNews(query: "Apple")
async let techNews = newsService.searchNews(query: "Technology")

do {
    let (h, a, t) = try await (headlines, appleNews, techNews)
    print("Titulares: \(h.count)")
    print("Apple: \(a.count)")
    print("Tech: \(t.count)")
} catch {
    print("Error: \(error)")
}
```

### Caso 4: Búsqueda dinámica
```swift
@State private var searchText = ""

VStack {
    SearchBar(text: $searchText)
    
    if !searchText.isEmpty {
        List(results) { article in
            ArticleRow(article: article)
        }
    }
}
.onChange(of: searchText) { newValue in
    if !newValue.isEmpty {
        Task {
            let results = try await newsService.searchNews(query: newValue)
            // Actualizar UI
        }
    }
}
```

## 🏗️ Estructura del proyecto recomendada

```
MyNewsApp/
├── Models/
│   └── NewsService.swift (o importar de framework)
├── ViewModels/
│   └── NewsViewModel.swift
├── Views/
│   ├── NewsListView.swift
│   ├── ArticleDetailView.swift
│   └── SearchView.swift
├── Utilities/
│   └── NetworkExtensions.swift
└── App.swift
```

## 📦 Métodos disponibles

### Obtener titulares
```swift
let articles = try await newsService.fetchTopHeadlines(
    country: String = "us",
    useCache: Bool = true
)
```

Códigos de país: `us`, `es`, `ar`, `fr`, `de`, `gb`, etc.

### Buscar noticias
```swift
let articles = try await newsService.searchNews(
    query: String,
    sortBy: String = "publishedAt",
    language: String = "en"
)
```

Opciones `sortBy`: `publishedAt`, `relevancy`, `popularity`

### Obtener con filtros avanzados
```swift
let articles = try await newsService.fetchNews(
    query: String,
    from: String? = nil,      // "2024-03-01"
    to: String? = nil,        // "2024-03-11"
    sortBy: String = "publishedAt",
    language: String = "en",
    pageSize: Int = 100,
    page: Int = 1
)
```

### Gestionar cache
```swift
// Limpiar cache
newsService.clearCache()

// Usar cache (si es < 5 minutos)
let articles = try await newsService.fetchTopHeadlines(useCache: true)

// Sin cache
let articles = try await newsService.fetchTopHeadlines(useCache: false)
```

## 🧪 Testing

### Ejecutar todas las pruebas
```swift
Task {
    let tests = NewsServiceTests(apiKey: "YOUR_KEY")
    await tests.runAllTests()
}
```

### Ejecutar prueba específica
```swift
Task {
    let tests = NewsServiceTests(apiKey: "YOUR_KEY")
    await tests.testFetchTopHeadlines()
}
```

## 🔐 Seguridad de API Key

### No hagas esto
```swift
// ❌ MALO - Expone la key en el código
const let API_KEY = "abc123def456"
```

### Hazlo así
```swift
// ✅ BUENO - Usar Info.plist
// En Info.plist:
// <key>NEWS_API_KEY</key>
// <string>abc123def456</string>

// En código:
if let plistPath = Bundle.main.path(forResource: "Info", ofType: "plist"),
   let plist = NSDictionary(contentsOfFile: plistPath),
   let apiKey = plist["NEWS_API_KEY"] as? String {
    let newsService = NewsService(apiKey: apiKey)
}
```

## 📊 Manejo de errores

```swift
do {
    let articles = try await newsService.fetchTopHeadlines()
} catch let error as NewsServiceError {
    switch error {
    case .invalidURL:
        print("URL inválida")
    case .networkError(let urlError):
        print("Error de red: \(urlError.localizedDescription)")
    case .decodingError(let decodingError):
        print("Error al decodificar: \(decodingError)")
    case .apiError(let message):
        print("Error de API: \(message)")
        // Verificar si es API key inválida
        if message.contains("401") {
            print("API Key inválida")
        }
    case .invalidResponse:
        print("Respuesta inválida del servidor")
    case .unknownError(let error):
        print("Error desconocido: \(error)")
    }
} catch {
    print("Error inesperado: \(error)")
}
```

## 🐛 Debugging

### Usar URLSession.debugSession
```swift
let debugSession = URLSession.debugSession
let newsService = NewsService(
    apiKey: "YOUR_KEY",
    session: debugSession
)
```

Esto loguea todas las peticiones y respuestas en la consola.

### Ver detalles de una petición
```
📡 ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Petición HTTP
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
URL: https://newsapi.org/v2/top-headlines?country=us&apiKey=...
Método: GET
Headers: [:]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

## ⚡ Optimizaciones

### 1. Cache
El servicio ya incluye cache automático de 5 minutos.

### 2. Peticiones concurrentes
Usar `async let` para múltiples peticiones:
```swift
async let a = service.fetchNews(query: "apple")
async let b = service.fetchNews(query: "google")
let (appleNews, googleNews) = try await (a, b)
```

### 3. Paginación
Para grandes conjuntos de resultados:
```swift
for page in 1...5 {
    let articles = try await newsService.fetchNews(
        query: "technology",
        page: page
    )
}
```

## 📱 Requisitos mínimos

- iOS 13.0+
- Swift 5.5+
- macOS 12+

## 🔗 Enlaces útiles

- [NewsAPI Documentation](https://newsapi.org/docs)
- [URLSession Apple Docs](https://developer.apple.com/documentation/foundation/urlsession)
- [Async/Await (WWDC 2021)](https://developer.apple.com/videos/play/wwdc2021/10195/)
- [Decodable Protocol](https://developer.apple.com/documentation/swift/decodable)

## 💡 Tips

1. **Siempre usa `Task`** para ejecutar código async fuera del contexto de una función async
2. **Usa `@MainActor`** para actualizar UI en el thread principal
3. **Guarda la instancia** del newsService como propiedad, no la recrees cada vez
4. **Lee la documentación** de NewsAPI para entender los límites del plan gratuito

---

**¡Tu NewsService para iOS está listo! 🎉**
