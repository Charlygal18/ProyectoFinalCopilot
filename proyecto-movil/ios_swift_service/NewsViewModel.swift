import Foundation
import Combine

// MARK: - ViewModel para SwiftUI

/// ViewModel que maneja el estado de las noticias
@MainActor
class NewsViewModel: ObservableObject {
    
    @Published var articles: [NewsArticle] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    private let newsService: NewsService
    
    init(newsService: NewsService = NewsService(apiKey: "YOUR_API_KEY")) {
        self.newsService = newsService
    }
    
    /// Carga los titulares principales
    func loadTopHeadlines(country: String = "us") {
        Task {
            await fetchTopHeadlines(country: country)
        }
    }
    
    /// Busca noticias por palabra clave
    func searchNews(query: String) {
        Task {
            await performSearch(query: query)
        }
    }
    
    // MARK: - Private Methods
    
    private func fetchTopHeadlines(country: String) async {
        isLoading = true
        errorMessage = nil
        
        do {
            articles = try await newsService.fetchTopHeadlines(country: country)
            print("✅ Titulares cargados: \(articles.count)")
        } catch {
            errorMessage = error.localizedDescription
            print("❌ Error: \(error.localizedDescription)")
        }
        
        isLoading = false
    }
    
    private func performSearch(query: String) async {
        isLoading = true
        errorMessage = nil
        
        do {
            articles = try await newsService.searchNews(query: query)
            print("✅ Búsqueda completada: \(articles.count) resultados")
        } catch {
            errorMessage = error.localizedDescription
            print("❌ Error en búsqueda: \(error.localizedDescription)")
        }
        
        isLoading = false
    }
}

// MARK: - SwiftUI View

/*
 import SwiftUI
 
 struct ContentView: View {
     @StateObject private var viewModel = NewsViewModel()
     @State private var searchText = ""
     
     var body: some View {
         NavigationView {
             ZStack {
                 if viewModel.isLoading {
                     ProgressView()
                 } else if !viewModel.articles.isEmpty {
                     List(viewModel.articles) { article in
                         NavigationLink(destination: ArticleDetailView(article: article)) {
                             ArticleRowView(article: article)
                         }
                     }
                 } else {
                     VStack {
                         Text("No hay noticias")
                             .font(.headline)
                         Text(viewModel.errorMessage ?? "")
                             .font(.caption)
                             .foregroundColor(.red)
                     }
                 }
             }
             .navigationTitle("Noticias")
             .searchable(text: $searchText, prompt: "Buscar noticias")
             .onSubmit(of: .search) {
                 if !searchText.isEmpty {
                     viewModel.searchNews(query: searchText)
                 }
             }
             .onAppear {
                 viewModel.loadTopHeadlines()
             }
         }
     }
 }
 
 struct ArticleRowView: View {
     let article: NewsArticle
     
     var body: some View {
         VStack(alignment: .leading) {
             Text(article.title)
                 .font(.headline)
             
             Text(article.description ?? "Sin descripción")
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
         .padding(.vertical, 4)
     }
     
     private func formatDate(_ dateString: String) -> String {
         let formatter = ISO8601DateFormatter()
         if let date = formatter.date(from: dateString) {
             return DateFormatter.localizedString(from: date, dateStyle: .short, timeStyle: .short)
         }
         return dateString
     }
 }
 */
