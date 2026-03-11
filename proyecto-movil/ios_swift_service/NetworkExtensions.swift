import Foundation

// MARK: - Network Interceptor para Logging

/// Interceptor de red para loguear todas las peticiones y respuestas
class NetworkLogger: NSObject, URLSessionDelegate {
    
    /// Registra detalles de la petición
    func logRequest(_ request: URLRequest) {
        print("""
        
        📨 ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
        Petición HTTP
        ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
        URL: \(request.url?.absoluteString ?? "N/A")
        Método: \(request.httpMethod ?? "GET")
        Headers: \(request.allHTTPHeaderFields ?? [:])
        ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
        """)
    }
    
    /// Registra detalles de la respuesta
    func logResponse(_ response: URLResponse, data: Data) {
        guard let httpResponse = response as? HTTPURLResponse else { return }
        
        let statusEmoji = (200...299).contains(httpResponse.statusCode) ? "✅" : "❌"
        
        print("""
        
        \(statusEmoji) ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
        Respuesta HTTP
        ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
        Status Code: \(httpResponse.statusCode)
        Content-Type: \(httpResponse.mimeType ?? "N/A")
        Data Size: \(ByteCountFormatter.string(fromByteCount: Int64(data.count), countStyle: .file))
        ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
        """)
        
        // Intentar decodificar como JSON para visualizar
        if let json = try? JSONSerialization.jsonObject(with: data),
           let prettyData = try? JSONSerialization.data(
               withJSONObject: json,
               options: [.prettyPrinted, .sortedKeys]
           ),
           let jsonString = String(data: prettyData, encoding: .utf8) {
            print("JSON Response:\n\(jsonString)\n")
        }
    }
    
    /// Registra errores
    func logError(_ error: Error) {
        print("""
        
        ⚠️ ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
        Error de Network
        ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
        Type: \(type(of: error))
        Message: \(error.localizedDescription)
        ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
        """)
    }
}

// MARK: - URLSession Extension

extension URLSession {
    
    /// Crea una sesión configurada para el desarrollo con logging
    static var debugSession: URLSession {
        let configuration = URLSessionConfiguration.default
        configuration.timeoutIntervalForRequest = 30
        configuration.timeoutIntervalForResource = 300
        configuration.waitsForConnectivity = true
        
        let logger = NetworkLogger()
        return URLSession(configuration: configuration, delegate: logger, delegateQueue: nil)
    }
    
    /// Método helper para realizar peticiones con async/await
    /// y procesar respuesta con una finalización en línea
    func dataWithDecoding<T: Decodable>(
        from url: URL,
        decoder: JSONDecoder = JSONDecoder(),
        decodeTo: @escaping (Data) throws -> T
    ) async throws -> T {
        let (data, response) = try await data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }
        
        guard (200...299).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }
        
        return try decodeTo(data)
    }
}

// MARK: - Date Extension para parseo ISO8601

extension Date {
    
    /// Parsea una fecha en formato ISO8601
    static func from(iso8601String: String) -> Date? {
        let formatter = ISO8601DateFormatter()
        return formatter.date(from: iso8601String)
    }
    
    /// Convierte a string ISO8601
    func toISO8601String() -> String {
        let formatter = ISO8601DateFormatter()
        return formatter.string(from: self)
    }
    
    /// Formatea para display
    func formatted() -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        return formatter.string(from: self)
    }
}

// MARK: - String Extension para URLs

extension String {
    
    /// Verifica si es una URL válida
    var isValidURL: Bool {
        if let url = URL(string: self) {
            return UIApplication.shared.canOpenURL(url)
        }
        return false
    }
}
