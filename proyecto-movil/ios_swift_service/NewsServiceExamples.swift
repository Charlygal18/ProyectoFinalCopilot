import Foundation
import UIKit

// MARK: - Ejemplos prácticos de NewsService

/// Ejemplos completos de uso del NewsService con async/await
class NewsServiceExamples {
    
    let newsService: NewsService
    
    init(apiKey: String) {
        self.newsService = NewsService(apiKey: apiKey)
    }
    
    // MARK: - Ejemplo 1: Petición simple
    /// Obtiene titulares principales de forma simple
    func example1_SimpleRequest() async {
        print("📚 EJEMPLO 1: Petición simple")
        
        do {
            let headlines = try await newsService.fetchTopHeadlines(country: "us")
            
            print("✅ Se obtuvieron \(headlines.count) titulares")
            
            // Mostrar primeros 3
            headlines.prefix(3).enumerated().forEach { index, article in
                print("""
                
                Noticia \(index + 1):
                  Título: \(article.title)
                  Fuente: \(article.source.name)
                  URL: \(article.url)
                """)
            }
            
        } catch {
            print("❌ Error: \(error.localizedDescription)")
        }
    }
    
    // MARK: - Ejemplo 2: Búsqueda con palabra clave
    /// Busca noticias sobre un tema específico
    func example2_SearchByKeyword() async {
        print("\n📚 EJEMPLO 2: Búsqueda por palabra clave")
        
        let searchQueries = ["Apple", "Tesla", "Bitcoin"]
        
        for query in searchQueries {
            do {
                print("\n🔍 Buscando: \(query)")
                
                let articles = try await newsService.searchNews(
                    query: query,
                    language: "en"
                )
                
                print("✅ Se encontraron \(articles.count) artículos sobre '\(query)'")
                
                if let firstArticle = articles.first {
                    print("   Primero: \(firstArticle.title)")
                }
                
            } catch {
                print("❌ Error en búsqueda: \(error.localizedDescription)")
            }
        }
    }
    
    // MARK: - Ejemplo 3: Búsqueda avanzada con filtros
    /// Busca noticias con filtros de fecha, idioma, etc.
    func example3_AdvancedSearch() async {
        print("\n📚 EJEMPLO 3: Búsqueda avanzada")
        
        do {
            let articles = try await newsService.fetchNews(
                query: "artificial intelligence",
                from: "2024-03-01",
                to: "2024-03-11",
                sortBy: "publishedAt",
                language: "en",
                pageSize: 10,
                page: 1
            )
            
            print("""
            ✅ Búsqueda completada
               Query: "artificial intelligence"
               Período: 2024-03-01 a 2024-03-11
               Resultados: \(articles.count)
            """)
            
            printArticlesList(articles)
            
        } catch {
            print("❌ Error: \(error.localizedDescription)")
        }
    }
    
    // MARK: - Ejemplo 4: Manejo de errores
    /// Demuestra cómo manejar diferentes tipos de errores
    func example4_ErrorHandling() async {
        print("\n📚 EJEMPLO 4: Manejo de errores")
        
        let apiKeyService = NewsService(apiKey: "invalid_key")
        
        do {
            // Esta llamada fallará
            let _ = try await apiKeyService.fetchTopHeadlines()
            
        } catch let error as NewsServiceError {
            print("❌ Error capturado:")
            print("""
            Tipo: \(type(of: error))
            Mensaje: \(error.errorDescription ?? "Sin descripción")
            """)
            
            // Manejar tipos específicos de error
            switch error {
            case .invalidURL:
                print("→ La URL es inválida")
            case .networkError(let urlError):
                print("→ Error de red: \(urlError.code)")
            case .decodingError(let decodingError):
                print("→ Error al decodificar: \(decodingError)")
            case .apiError(let message):
                print("→ Error de API: \(message)")
            case .invalidResponse:
                print("→ Respuesta inválida del servidor")
            case .unknownError(let error):
                print("→ Error desconocido: \(error)")
            }
            
        } catch {
            print("❌ Error inesperado: \(error)")
        }
    }
    
    // MARK: - Ejemplo 5: Operaciones concurrentes
    /// Realiza múltiples peticiones de forma concurrente
    func example5_ConcurrentRequests() async {
        print("\n📚 EJEMPLO 5: Peticiones concurrentes")
        
        let startTime = Date()
        
        async let headlines = newsService.fetchTopHeadlines(country: "us")
        async let appleNews = newsService.searchNews(query: "Apple")
        async let techNews = newsService.searchNews(query: "Technology")
        
        do {
            let (h, a, t) = try await (headlines, appleNews, techNews)
            
            let elapsed = Date().timeIntervalSince(startTime)
            
            print("""
            ✅ Peticiones concurrentes completadas en \(String(format: "%.2f", elapsed))s
               Titulares: \(h.count) artículos
               Apple: \(a.count) artículos
               Tecnología: \(t.count) artículos
            """)
            
        } catch {
            print("❌ Error: \(error.localizedDescription)")
        }
    }
    
    // MARK: - Ejemplo 6: Usando closures inline
    /// Demuestra el uso de closures inline para procesar datos
    func example6_InlineClosures() async {
        print("\n📚 EJEMPLO 6: Finalizaciones/Closures inline")
        
        do {
            // Este es un ejemplo de cómo usarías la closure inline
            // dentro del método performRequest para procesar datos
            
            let articles = try await newsService.fetchTopHeadlines()
            
            // Usando closures inline para filtrar y mapear
            let processedArticles = articles
                .filter { !$0.title.isEmpty }
                .map { article -> (title: String, source: String) in
                    ("[\(article.source.name)] \(article.title)", article.source.name)
                }
            
            print("✅ Procesados \(processedArticles.count) artículos con closures")
            
            processedArticles.prefix(3).forEach { item in
                print("   \(item.title)")
            }
            
        } catch {
            print("❌ Error: \(error.localizedDescription)")
        }
    }
    
    // MARK: - Ejemplo 7: Paginación
    /// Demuestra cómo paginar resultados
    func example7_Pagination() async {
        print("\n📚 EJEMPLO 7: Paginación de resultados")
        
        let query = "coronavirus"
        let pageSize = 20
        
        for page in 1...3 {
            do {
                print("\n📄 Página \(page):")
                
                let articles = try await newsService.fetchNews(
                    query: query,
                    pageSize: pageSize,
                    page: page
                )
                
                print("✅ Se obtuvieron \(articles.count) artículos")
                
                articles.prefix(2).forEach { article in
                    print("   • \(article.title)")
                }
                
            } catch {
                print("❌ Error en página \(page): \(error.localizedDescription)")
                break
            }
        }
    }
    
    // MARK: - Ejemplo 8: Transformación de datos
    /// Transforma los datos obtenidos en estructuras útiles
    func example8_DataTransformation() async {
        print("\n📚 EJEMPLO 8: Transformación de datos")
        
        do {
            let articles = try await newsService.fetchTopHeadlines()
            
            // Agrupar por fuente
            let groupedBySource = Dictionary(grouping: articles, by: { $0.source.name })
            
            print("✅ Artículos agrupados por fuente:")
            
            groupedBySource.forEach { source, articles in
                print("\n   \(source): \(articles.count) artículos")
                articles.prefix(2).forEach { article in
                    print("      - \(article.title)")
                }
            }
            
        } catch {
            print("❌ Error: \(error.localizedDescription)")
        }
    }
    
    // MARK: - Ejecutar todos los ejemplos
    func runAllExamples() async {
        print("""
        
        ╔════════════════════════════════════════════╗
        ║    EJEMPLOS DE NEWSSERVICE CON ASYNC/AWAIT ║
        ╚════════════════════════════════════════════╝
        
        """)
        
        await example1_SimpleRequest()
        await example2_SearchByKeyword()
        await example3_AdvancedSearch()
        await example4_ErrorHandling()
        await example5_ConcurrentRequests()
        await example6_InlineClosures()
        await example7_Pagination()
        await example8_DataTransformation()
        
        print("""
        
        ╔════════════════════════════════════════════╗
        ║         EJEMPLOS COMPLETADOS ✅            ║
        ╚════════════════════════════════════════════╝
        
        """)
    }
    
    // MARK: - Helper Methods
    
    private func printArticlesList(_ articles: [NewsArticle]) {
        articles.enumerated().forEach { index, article in
            print("""
            
            \(index + 1). \(article.title)
               Autor: \(article.author ?? "Desconocido")
               Fuente: \(article.source.name)
               URL: \(article.url)
               Publicado: \(article.publishedAt)
            """)
        }
    }
}

// MARK: - Usage en UIViewController

/*
 class NewsViewController: UIViewController {
     
     let newsService = NewsService(apiKey: "YOUR_API_KEY")
     
     override func viewDidLoad() {
         super.viewDidLoad()
         loadNews()
     }
     
     private func loadNews() {
         Task {
             do {
                 let articles = try await newsService.fetchTopHeadlines()
                 
                 DispatchQueue.main.async {
                     self.displayArticles(articles)
                 }
             } catch {
                 self.showError(error.localizedDescription)
             }
         }
     }
     
     private func displayArticles(_ articles: [NewsArticle]) {
         // Actualizar UI
     }
     
     private func showError(_ message: String) {
         let alert = UIAlertController(
             title: "Error",
             message: message,
             preferredStyle: .alert
         )
         alert.addAction(UIAlertAction(title: "OK", style: .default))
         present(alert, animated: true)
     }
 }
 */

// MARK: - Usage en SwiftUI

/*
 import SwiftUI
 
 @main
 struct NewsApp: App {
     var body: some Scene {
         WindowGroup {
             ContentView()
                 .environmentObject(NewsViewModel())
         }
     }
 }
 
 struct ContentView: View {
     @StateObject private var viewModel = NewsViewModel()
     
     var body: some View {
         NavigationView {
             ZStack {
                 if viewModel.isLoading {
                     ProgressView()
                 } else if !viewModel.articles.isEmpty {
                     List(viewModel.articles) { article in
                         ArticleRow(article: article)
                     }
                 } else if let error = viewModel.errorMessage {
                     VStack {
                         Image(systemName: "exclamationmark.circle")
                             .font(.largeTitle)
                         Text("Error")
                             .font(.headline)
                         Text(error)
                             .font(.caption)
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
 
 struct ArticleRow: View {
     let article: NewsArticle
     
     var body: some View {
         VStack(alignment: .leading, spacing: 4) {
             Text(article.title)
                 .font(.headline)
                 .lineLimit(2)
             
             Text(article.description ?? "")
                 .font(.caption)
                 .foregroundColor(.gray)
                 .lineLimit(2)
             
             HStack {
                 Text(article.source.name)
                     .font(.caption2)
                 
                 Spacer()
                 
                 Text(formatDate(article.publishedAt))
                     .font(.caption2)
             }
             .foregroundColor(.secondary)
         }
         .padding(.vertical, 8)
     }
     
     private func formatDate(_ dateString: String) -> String {
         let formatter = ISO8601DateFormatter()
         if let date = formatter.date(from: dateString) {
             return DateFormatter.localizedString(
                 from: date,
                 dateStyle: .short,
                 timeStyle: .short
             )
         }
         return dateString
     }
 }
 */
