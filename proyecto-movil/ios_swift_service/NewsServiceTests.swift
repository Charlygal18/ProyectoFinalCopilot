import Foundation

// MARK: - Test Cases para NewsService

/// Suite de pruebas para el NewsService
/// Usando async/await y finalizaciones en línea
class NewsServiceTests {
    
    let newsService: NewsService
    
    init(apiKey: String = "test_api_key") {
        self.newsService = NewsService(apiKey: apiKey)
    }
    
    // MARK: - Test Methods
    
    /// Prueba: Obtener titulares principales
    func testFetchTopHeadlines() async {
        print("🧪 Test: Obtener titulares principales")
        
        do {
            let articles = try await newsService.fetchTopHeadlines(country: "us")
            
            print("✅ Éxito: Se obtuvieron \(articles.count) artículos")
            articles.prefix(3).forEach { article in
                print("  - \(article.title)")
            }
            
        } catch {
            print("❌ Error: \(error.localizedDescription)")
        }
    }
    
    /// Prueba: Buscar noticias
    func testSearchNews() async {
        print("🧪 Test: Buscar noticias")
        
        do {
            let articles = try await newsService.searchNews(
                query: "Apple",
                language: "en"
            )
            
            print("✅ Éxito: Se encontraron \(articles.count) artículos sobre 'Apple'")
            articles.prefix(3).forEach { article in
                print("  - \(article.title)")
            }
            
        } catch {
            print("❌ Error: \(error.localizedDescription)")
        }
    }
    
    /// Prueba: Obtener noticias con filtros avanzados
    func testFetchNewsWithFilters() async {
        print("🧪 Test: Noticias con filtros avanzados")
        
        do {
            let articles = try await newsService.fetchNews(
                query: "technology",
                from: "2024-03-01",
                to: "2024-03-11",
                language: "en",
                pageSize: 10
            )
            
            print("✅ Éxito: Se obtuvieron \(articles.count) artículos de tecnología")
            articles.prefix(3).forEach { article in
                print("  - \(article.title)")
            }
            
        } catch {
            print("❌ Error: \(error.localizedDescription)")
        }
    }
    
    /// Prueba: Cache de artículos
    func testCaching() async {
        print("🧪 Test: Sistema de cache")
        
        do {
            // Primera llamada (sin cache)
            let start1 = Date()
            let articles1 = try await newsService.fetchTopHeadlines(useCache: true)
            let time1 = Date().timeIntervalSince(start1)
            print("✅ Primera petición: \(articles1.count) artículos en \(String(format: "%.2f", time1))s")
            
            // Segunda llamada (con cache)
            let start2 = Date()
            let articles2 = try await newsService.fetchTopHeadlines(useCache: true)
            let time2 = Date().timeIntervalSince(start2)
            print("✅ Segunda petición (cache): \(articles2.count) artículos en \(String(format: "%.2f", time2))s")
            
            print("⏱️  Cache aceleró la petición \(Int(time1/time2))x")
            
        } catch {
            print("❌ Error: \(error.localizedDescription)")
        }
    }
    
    /// Prueba: Manejo de errores
    func testErrorHandling() async {
        print("🧪 Test: Manejo de errores")
        
        let invalidService = NewsService(apiKey: "invalid_key")
        
        do {
            let _ = try await invalidService.fetchTopHeadlines()
            print("❌ Debería haber fallado")
        } catch {
            print("✅ Error correctamente capturado: \(error.localizedDescription)")
        }
    }
    
    /// Prueba: Decodificación JSON
    func testJSONDecoding() {
        print("🧪 Test: Decodificación JSON")
        
        let jsonData = """
        {
            "status": "ok",
            "totalResults": 1,
            "articles": [{
                "source": {"id": null, "name": "Test Source"},
                "author": "Test Author",
                "title": "Test Title",
                "description": "Test Description",
                "url": "https://example.com",
                "urlToImage": null,
                "publishedAt": "2024-03-11T12:00:00Z",
                "content": "Test Content"
            }]
        }
        """.data(using: .utf8) ?? Data()
        
        do {
            let response = try JSONDecoder().decode(NewsAPIResponse.self, from: jsonData)
            print("✅ JSON decodificado correctamente")
            print("   Status: \(response.status)")
            print("   Total: \(response.totalResults)")
            print("   Artículos: \(response.articles.count)")
            
            if let article = response.articles.first {
                print("   Primer artículo: \(article.title)")
            }
            
        } catch {
            print("❌ Error al decodificar: \(error)")
        }
    }
    
    /// Ejecuta todas las pruebas
    func runAllTests() async {
        print("""
        
        ================================
        ⚙️  EJECUTANDO SUITE DE PRUEBAS
        ================================
        
        """)
        
        await testFetchTopHeadlines()
        print("")
        
        await testSearchNews()
        print("")
        
        await testFetchNewsWithFilters()
        print("")
        
        await testCaching()
        print("")
        
        await testErrorHandling()
        print("")
        
        testJSONDecoding()
        print("")
        
        print("""
        ================================
        ✅ SUITE DE PRUEBAS COMPLETADA
        ================================
        
        """)
    }
}

// MARK: - Usage

/*
 // Ejecutar pruebas
 Task {
     let tests = NewsServiceTests(apiKey: "YOUR_API_KEY")
     await tests.runAllTests()
 }
 */
