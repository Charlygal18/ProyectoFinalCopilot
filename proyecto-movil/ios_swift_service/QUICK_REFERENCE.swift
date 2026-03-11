import Foundation

// MARK: - Referencia rápida de NewsService

/// Este archivo es una referencia rápida para usar NewsService
/// Copia y pega los ejemplos que necesites

// ====================================================================
// EJEMPLO BÁSICO: Obtener titulares principales
// ====================================================================

func basicExample() async {
    let newsService = NewsService(apiKey: "YOUR_API_KEY")
    
    do {
        let headlines = try await newsService.fetchTopHeadlines(country: "us")
        
        // Procesar resultados
        for article in headlines {
            print("\(article.title) - \(article.source.name)")
        }
        
    } catch {
        print("Error: \(error.localizedDescription)")
    }
}

// ====================================================================
// EJEMPLO INTERMEDIO: Búsqueda con manejo de errores
// ====================================================================

func intermediateExample() async {
    let newsService = NewsService(apiKey: "YOUR_API_KEY")
    
    do {
        let articles = try await newsService.searchNews(
            query: "Apple",
            language: "en"
        )
        
        print("Encontrados \(articles.count) artículos")
        
        // Usar closures inline para filtrar
        let recent = articles.filter { article in
            article.publishedAt.contains("2024-03")
        }
        
        print("Recientes: \(recent.count)")
        
    } catch let error as NewsServiceError {
        // Manejo específico de errores
        switch error {
        case .apiError(let message):
            print("Error de API: \(message)")
        case .networkError(let urlError):
            print("Error de red: \(urlError)")
        default:
            print("Otro error: \(error)")
        }
    } catch {
        print("Error inesperado: \(error)")
    }
}

// ====================================================================
// EJEMPLO AVANZADO: Peticiones concurrentes
// ====================================================================

func advancedExample() async {
    let newsService = NewsService(apiKey: "YOUR_API_KEY")
    
    do {
        // Peticiones en paralelo
        async let headlines = newsService.fetchTopHeadlines(country: "us")
        async let tech = newsService.searchNews(query: "Technology")
        async let business = newsService.searchNews(query: "Business")
        
        let (h, t, b) = try await (headlines, tech, business)
        
        print("""
        Resultados:
        - Titulares: \(h.count)
        - Tecnología: \(t.count)
        - Negocios: \(b.count)
        """)
        
    } catch {
        print("Error: \(error.localizedDescription)")
    }
}

// ====================================================================
// EJEMPLO PARA SWIFTUI: ViewModel
// ====================================================================

@MainActor
class QuickNewsViewModel: ObservableObject {
    
    @Published var articles: [NewsArticle] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let newsService: NewsService
    
    init() {
        self.newsService = NewsService(apiKey: "YOUR_API_KEY")
    }
    
    func loadNews() {
        Task {
            isLoading = true
            errorMessage = nil
            
            do {
                articles = try await newsService.fetchTopHeadlines()
            } catch {
                errorMessage = error.localizedDescription
            }
            
            isLoading = false
        }
    }
    
    func search(query: String) {
        Task {
            isLoading = true
            errorMessage = nil
            
            do {
                articles = try await newsService.searchNews(query: query)
            } catch {
                errorMessage = error.localizedDescription
            }
            
            isLoading = false
        }
    }
}

// ====================================================================
// EJEMPLO PARA UITABLEVIEW
// ====================================================================

class QuickNewsTableViewController: UITableViewController {
    
    private let newsService = NewsService(apiKey: "YOUR_API_KEY")
    private var articles: [NewsArticle] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        loadNews()
    }
    
    private func loadNews() {
        Task {
            do {
                articles = try await newsService.fetchTopHeadlines()
                
                DispatchQueue.main.async {
                    self.tableView.reloadData()
                }
            } catch {
                self.showAlert("Error", error.localizedDescription)
            }
        }
    }
    
    // MARK: - UITableViewDataSource
    
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        articles.count
    }
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "NewsCell", for: indexPath)
        let article = articles[indexPath.row]
        
        var config = cell.defaultContentConfiguration()
        config.text = article.title
        config.secondaryText = article.source.name
        cell.contentConfiguration = config
        
        return cell
    }
    
    private func showAlert(_ title: String, _ message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}

// ====================================================================
// EJEMPLO: Usar closures inline para procesar datos
// ====================================================================

func closureInlineExample() async {
    let newsService = NewsService(apiKey: "YOUR_API_KEY")
    
    do {
        let articles = try await newsService.fetchTopHeadlines()
        
        // Procesar con closures inline
        let processed = articles.map { article -> String in
            "[\(article.source.name)] \(article.title)"
        }
        
        // Filtrar con closure inline
        let filtered = processed.filter { title in
            title.count < 100
        }
        
        print("Procesados: \(processed.count)")
        print("Filtrados: \(filtered.count)")
        
    } catch {
        print("Error: \(error.localizedDescription)")
    }
}

// ====================================================================
// EJEMPLO: Transformar JSON a objetos personalizados
// ====================================================================

struct CustomNews {
    let headline: String
    let publication: String
    let link: String
    let postedAt: String
}

func jsonTransformExample() async {
    let newsService = NewsService(apiKey: "YOUR_API_KEY")
    
    do {
        let articles = try await newsService.fetchTopHeadlines()
        
        // Transformar a objeto personalizado usando closure inline
        let customNews = articles.compactMap { article -> CustomNews in
            CustomNews(
                headline: article.title,
                publication: article.source.name,
                link: article.url,
                postedAt: article.publishedAt
            )
        }
        
        print("Transformados \(customNews.count) artículos")
        
    } catch {
        print("Error: \(error.localizedDescription)")
    }
}

// ====================================================================
// Guía rápida de métodos disponibles
// ====================================================================

/*

1. OBTENER TITULARES
   let articles = try await newsService.fetchTopHeadlines(
       country: "us",          // Código de país
       useCache: true          // Usar cache si está disponible
   )

2. BUSCAR NOTICIAS
   let articles = try await newsService.searchNews(
       query: "Apple",         // Palabra clave
       sortBy: "publishedAt",  // publishedAt, relevancy, popularity
       language: "en"          // Código de idioma
   )

3. BÚSQUEDA AVANZADA
   let articles = try await newsService.fetchNews(
       query: "technology",
       from: "2024-03-01",     // YYYY-MM-DD
       to: "2024-03-11",       // YYYY-MM-DD
       sortBy: "publishedAt",
       language: "en",
       pageSize: 100,          // 1-100
       page: 1                 // Número de página
   )

4. LIMPIAR CACHE
   newsService.clearCache()

*/

// ====================================================================
// Estructura de un Artículo (NewsArticle)
// ====================================================================

/*

NewsArticle:
├── id: String                  // Identificador único
├── source: NewsSource          // Información de la fuente
│   ├── id: String?
│   └── name: String
├── author: String?             // Autor del artículo
├── title: String               // Título principal
├── description: String?        // Descripción corta
├── url: String                 // URL del artículo
├── urlToImage: String?         // URL de la imagen
├── publishedAt: String         // Fecha (ISO 8601)
└── content: String?            // Contenido completo

Ejemplo JSON:
{
  "source": {"id": null, "name": "BBC News"},
  "author": "John Smith",
  "title": "Breaking: New technology discovered",
  "description": "Scientists announced a breakthrough...",
  "url": "https://bbc.com/news/...",
  "urlToImage": "https://bbc.com/image.jpg",
  "publishedAt": "2024-03-11T15:30:00Z",
  "content": "Full article content here..."
}

*/

// ====================================================================
// Códigos de país soportados
// ====================================================================

/*
ae🇦🇪  ar🇦🇷  at🇦🇹  au🇦🇺  be🇧🇪  bg🇧🇬  br🇧🇷  by🇧🇾  
ca🇨🇦  ch🇨🇭  cn🇨🇳  co🇨🇴  cu🇨🇺  cz🇨🇿  de🇩🇪  eg🇪🇬  
fr🇫🇷  gb🇬🇧  gr🇬🇷  hk🇭🇰  hu🇭🇺  id🇮🇩  ie🇮🇪  il🇮🇱  
in🇮🇳  it🇮🇹  jp🇯🇵  kr🇰🇷  lt🇱🇹  lv🇱🇻  ma🇲🇦  mx🇲🇽  
my🇲🇾  ng🇳🇬  nl🇳🇱  no🇳🇴  nz🇳🇿  ph🇵🇭  pl🇵🇱  pt🇵🇹  
ro🇷🇴  rs🇷🇸  ru🇷🇺  sa🇸🇦  se🇸🇪  sg🇸🇬  si🇸🇮  sk🇸🇰  
th🇹🇭  tr🇹🇷  tw🇹🇼  ua🇺🇦  us🇺🇸  ve🇻🇪  za🇿🇦
*/

// ====================================================================
// Idiomas soportados
// ====================================================================

/*
ar: Arabic
de: German
en: English
es: Spanish
fr: French
he: Hebrew
it: Italian
nl: Dutch
no: Norwegian
pt: Portuguese
ru: Russian
sv: Swedish
ud: Urdu
zh: Chinese
*/

// ====================================================================
// CHECKLIST: Antes de usar NewsService
// ====================================================================

/*
□ Obtuviste API key en https://newsapi.org/
□ Reemplazaste "YOUR_API_KEY" con tu clave real
□ Importaste los 4 archivos Swift en tu proyecto
□ Tu target mínimo es iOS 13.0 o superior
□ Incluiste URLSession en tu sesión (opcional, .shared por defecto)
□ Entiendes async/await básico
□ Revisaste los ejemplos en NewsServiceExamples.swift
*/
