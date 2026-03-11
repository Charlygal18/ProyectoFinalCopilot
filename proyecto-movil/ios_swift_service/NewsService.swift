import Foundation

// MARK: - Models

/// Representa una fuente de noticias
struct NewsSource: Decodable {
    let id: String?
    let name: String
    
    enum CodingKeys: String, CodingKey {
        case id
        case name
    }
}

/// Representa un artículo de noticia completo
struct NewsArticle: Decodable, Identifiable {
    let id: String
    let source: NewsSource
    let author: String?
    let title: String
    let description: String?
    let url: String
    let urlToImage: String?
    let publishedAt: String
    let content: String?
    
    enum CodingKeys: String, CodingKey {
        case source
        case author
        case title
        case description
        case url
        case urlToImage
        case publishedAt
        case content
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        source = try container.decode(NewsSource.self, forKey: .source)
        author = try container.decodeIfPresent(String.self, forKey: .author)
        title = try container.decode(String.self, forKey: .title)
        description = try container.decodeIfPresent(String.self, forKey: .description)
        url = try container.decode(String.self, forKey: .url)
        urlToImage = try container.decodeIfPresent(String.self, forKey: .urlToImage)
        publishedAt = try container.decode(String.self, forKey: .publishedAt)
        content = try container.decodeIfPresent(String.self, forKey: .content)
        
        // Generar ID único basado en URL y título
        id = UUID().uuidString
    }
}

/// Respuesta completa de la API de NewsAPI
struct NewsAPIResponse: Decodable {
    let status: String
    let totalResults: Int
    let articles: [NewsArticle]
    
    enum CodingKeys: String, CodingKey {
        case status
        case totalResults
        case articles
    }
}

// MARK: - Error Handling

/// Errores personalizados para el servicio de noticias
enum NewsServiceError: LocalizedError {
    case invalidURL
    case networkError(URLError)
    case decodingError(DecodingError)
    case invalidResponse
    case apiError(String)
    case unknownError(Error)
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "La URL de la API es inválida"
        case .networkError(let error):
            return "Error de red: \(error.localizedDescription)"
        case .decodingError(let error):
            return "Error al decodificar la respuesta: \(error.localizedDescription)"
        case .invalidResponse:
            return "Respuesta inválida del servidor"
        case .apiError(let message):
            return "Error de la API: \(message)"
        case .unknownError(let error):
            return "Error desconocido: \(error.localizedDescription)"
        }
    }
}

// MARK: - News Service

/// Servicio para consumir la API de NewsAPI
/// Usa async/await con URLSession para peticiones de red asincrónicas
actor NewsService {
    
    // MARK: - Properties
    
    private let apiKey: String
    private let baseURL = "https://newsapi.org/"
    private let session: URLSession
    
    // Cache de artículos
    private var cachedArticles: [NewsArticle] = []
    private var lastFetchTime: Date?
    private let cacheExpiration: TimeInterval = 300 // 5 minutos
    
    // MARK: - Initialization
    
    /// Inicializa el servicio de noticias
    /// - Parameter apiKey: Tu API key de NewsAPI
    init(apiKey: String, session: URLSession = .shared) {
        self.apiKey = apiKey
        self.session = session
    }
    
    // MARK: - Public Methods
    
    /// Obtiene los titulares principales
    /// - Parameters:
    ///   - country: Código de país (ej: "us", "es")
    ///   - useCache: Si se debe usar cache si está disponible
    /// - Returns: Array de artículos
    func fetchTopHeadlines(
        country: String = "us",
        useCache: Bool = true
    ) async throws -> [NewsArticle] {
        
        // Verificar cache
        if useCache, isCacheValid() {
            return cachedArticles
        }
        
        let endpoint = "v2/top-headlines"
        var queryItems = [
            URLQueryItem(name: "country", value: country),
            URLQueryItem(name: "apiKey", value: apiKey)
        ]
        
        return try await performRequest(
            endpoint: endpoint,
            queryItems: queryItems
        ) { data in
            try JSONDecoder().decode(NewsAPIResponse.self, from: data).articles
        }
    }
    
    /// Busca noticias por palabra clave
    /// - Parameters:
    ///   - query: Palabra clave de búsqueda
    ///   - sortBy: Ordenamiento ("publishedAt", "relevancy", "popularity")
    ///   - language: Código de idioma
    /// - Returns: Array de artículos
    func searchNews(
        query: String,
        sortBy: String = "publishedAt",
        language: String = "en"
    ) async throws -> [NewsArticle] {
        
        let endpoint = "v2/everything"
        let queryItems = [
            URLQueryItem(name: "q", value: query),
            URLQueryItem(name: "sortBy", value: sortBy),
            URLQueryItem(name: "language", value: language),
            URLQueryItem(name: "apiKey", value: apiKey)
        ]
        
        return try await performRequest(
            endpoint: endpoint,
            queryItems: queryItems
        ) { data in
            try JSONDecoder().decode(NewsAPIResponse.self, from: data).articles
        }
    }
    
    /// Obtiene noticias con filtros avanzados
    /// - Parameters:
    ///   - query: Palabra clave
    ///   - from: Fecha inicial (YYYY-MM-DD)
    ///   - to: Fecha final (YYYY-MM-DD)
    ///   - sortBy: Ordenamiento
    ///   - language: Idioma
    ///   - pageSize: Cantidad de resultados por página
    ///   - page: Número de página
    /// - Returns: Array de artículos
    func fetchNews(
        query: String,
        from: String? = nil,
        to: String? = nil,
        sortBy: String = "publishedAt",
        language: String = "en",
        pageSize: Int = 100,
        page: Int = 1
    ) async throws -> [NewsArticle] {
        
        let endpoint = "v2/everything"
        var queryItems = [
            URLQueryItem(name: "q", value: query),
            URLQueryItem(name: "sortBy", value: sortBy),
            URLQueryItem(name: "language", value: language),
            URLQueryItem(name: "pageSize", value: String(pageSize)),
            URLQueryItem(name: "page", value: String(page)),
            URLQueryItem(name: "apiKey", value: apiKey)
        ]
        
        if let from = from {
            queryItems.append(URLQueryItem(name: "from", value: from))
        }
        if let to = to {
            queryItems.append(URLQueryItem(name: "to", value: to))
        }
        
        return try await performRequest(
            endpoint: endpoint,
            queryItems: queryItems
        ) { data in
            try JSONDecoder().decode(NewsAPIResponse.self, from: data).articles
        }
    }
    
    /// Limpia el cache de artículos
    func clearCache() {
        cachedArticles.removeAll()
        lastFetchTime = nil
    }
    
    // MARK: - Private Methods
    
    /// Realiza una petición HTTP genérica con async/await
    /// Usa una finalización en línea para procesar la respuesta
    /// - Parameters:
    ///   - endpoint: Endpoint de la API
    ///   - queryItems: Parámetros de query
    ///   - decoder: Finalización en línea para decodificar y procesar los datos
    /// - Returns: Resultado procesado por la finalización
    private func performRequest<T>(
        endpoint: String,
        queryItems: [URLQueryItem],
        decoder: @escaping (Data) throws -> T
    ) async throws -> T {
        
        // Construir URL
        guard var urlComponents = URLComponents(string: baseURL + endpoint) else {
            throw NewsServiceError.invalidURL
        }
        urlComponents.queryItems = queryItems
        
        guard let url = urlComponents.url else {
            throw NewsServiceError.invalidURL
        }
        
        // Log de la petición
        print("📡 Petición: \(url.absoluteString)")
        
        do {
            // Realizar la petición con async/await
            let (data, response) = try await session.data(from: url)
            
            // Validar respuesta HTTP
            guard let httpResponse = response as? HTTPURLResponse else {
                throw NewsServiceError.invalidResponse
            }
            
            print("✅ Respuesta: \(httpResponse.statusCode)")
            
            // Verificar código de estado
            switch httpResponse.statusCode {
            case 200...299:
                break
            case 401:
                throw NewsServiceError.apiError("API Key inválida o expirada (401)")
            case 429:
                throw NewsServiceError.apiError("Demasiadas peticiones (429)")
            case 500...599:
                throw NewsServiceError.apiError("Error del servidor (\(httpResponse.statusCode))")
            default:
                throw NewsServiceError.apiError("Error HTTP \(httpResponse.statusCode)")
            }
            
            // Decodificar con la finalización en línea
            let result = try decoder(data)
            
            // Actualizar cache
            if let articles = result as? [NewsArticle] {
                self.cachedArticles = articles
                self.lastFetchTime = Date()
            }
            
            return result
            
        } catch let error as URLError {
            throw NewsServiceError.networkError(error)
        } catch let error as DecodingError {
            throw NewsServiceError.decodingError(error)
        } catch let error as NewsServiceError {
            throw error
        } catch {
            throw NewsServiceError.unknownError(error)
        }
    }
    
    /// Verifica si el cache es válido
    private func isCacheValid() -> Bool {
        guard let lastFetchTime = lastFetchTime else { return false }
        return Date().timeIntervalSince(lastFetchTime) < cacheExpiration
    }
}

// MARK: - Usage Example

/*
 // Ejemplo de uso:
 
 let newsService = NewsService(apiKey: "YOUR_API_KEY")
 
 // Obtener titulares principales
 Task {
     do {
         let headlines = try await newsService.fetchTopHeadlines(country: "us")
         for article in headlines {
             print("\(article.title) - \(article.source.name)")
         }
     } catch {
         print("Error: \(error.localizedDescription)")
     }
 }
 
 // Buscar noticias
 Task {
     do {
         let articles = try await newsService.searchNews(
             query: "Apple",
             language: "en"
         )
         print("Encontradas \(articles.count) noticias")
     } catch {
         print("Error: \(error.localizedDescription)")
     }
 }
 
 // Búsqueda avanzada
 Task {
     do {
         let articles = try await newsService.fetchNews(
             query: "technology",
             from: "2024-03-01",
             to: "2024-03-11",
             language: "en",
             pageSize: 50
         )
         print("Articles retrieved: \(articles.count)")
     } catch {
         print("Error: \(error.localizedDescription)")
     }
 }
 */
