package com.ejemplo.proyectomovil.ui.news

import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import com.ejemplo.proyectomovil.data.model.Article
import com.ejemplo.proyectomovil.data.remote.ApiClient
import com.ejemplo.proyectomovil.utils.Logger
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.launch

/**
 * ViewModel para la pantalla de noticias
 * Gestiona el estado de los artículos y coordina con NewsService
 */
class NewsViewModel : ViewModel() {
    
    // MARK: - Published properties (observable)
    
    /**
     * Lista de artículos
     * Se actualiza automáticamente en la UI cuando cambia
     */
    private val _articles = MutableStateFlow<List<Article>>(emptyList())
    val articles: StateFlow<List<Article>> = _articles.asStateFlow()
    
    /**
     * Indica si se están cargando los datos
     * Se usa para mostrar ProgressView
     */
    private val _isLoading = MutableStateFlow(false)
    val isLoading: StateFlow<Boolean> = _isLoading.asStateFlow()
    
    /**
     * Mensaje de error si ocurre algo
     */
    private val _errorMessage = MutableStateFlow<String?>(null)
    val errorMessage: StateFlow<String?> = _errorMessage.asStateFlow()
    
    /**
     * Indica si la carga fue exitosa
     */
    private val _isSuccess = MutableStateFlow(false)
    val isSuccess: StateFlow<Boolean> = _isSuccess.asStateFlow()
    
    // MARK: - Public methods
    
    /**
     * Carga los titulares principales desde NewsAPI
     */
    fun loadTopHeadlines(country: String = "us") {
        loadArticles {
            ApiClient.newsApiService.getTopHeadlines(
                country = country,
                apiKey = ApiClient.NEWS_API_KEY
            )
        }
    }
    
    /**
     * Busca noticias por palabra clave
     */
    fun searchNews(query: String) {
        loadArticles {
            ApiClient.newsApiService.searchNews(
                q = query,
                apiKey = ApiClient.NEWS_API_KEY
            )
        }
    }
    
    /**
     * Obtiene noticias con filtros avanzados
     */
    fun fetchNews(
        query: String,
        from: String? = null,
        to: String? = null,
        sortBy: String = "publishedAt",
        language: String = "en",
        pageSize: Int = 100,
        page: Int = 1
    ) {
        loadArticles {
            ApiClient.newsApiService.getNews(
                q = query,
                from = from,
                to = to,
                sortBy = sortBy,
                language = language,
                pageSize = pageSize,
                page = page,
                apiKey = ApiClient.NEWS_API_KEY
            )
        }
    }
    
    /**
     * Limpia los artículos y errores
     */
    fun clear() {
        _articles.value = emptyList()
        _errorMessage.value = null
        _isSuccess.value = false
    }
    
    // MARK: - Private methods
    
    /**
     * Método generic para cargar artículos
     * Usa una lambda para ejecutar la petición
     */
    private fun loadArticles(request: suspend () -> com.ejemplo.proyectomovil.data.model.NewsApiResponse) {
        viewModelScope.launch {
            try {
                _isLoading.value = true
                _errorMessage.value = null
                _isSuccess.value = false
                
                Logger.d("Iniciando carga de noticias...")
                
                // Ejecutar la petición
                val response = request()
                
                if (response.status == "ok") {
                    _articles.value = response.articles
                    _isSuccess.value = true
                    
                    Logger.d("✅ Noticias cargadas: ${response.articles.size}")
                    
                } else {
                    val errorMsg = "Error en la API: ${response.status}"
                    _errorMessage.value = errorMsg
                    Logger.e(errorMsg)
                    showMockData()
                }
                
            } catch (e: Exception) {
                val errorMsg = "Error al cargar noticias: ${e.message}"
                _errorMessage.value = errorMsg
                Logger.e(errorMsg, e)
                
                // Mostrar datos de prueba en caso de error
                showMockData()
                
            } finally {
                _isLoading.value = false
            }
        }
    }
    
    /**
     * Muestra datos de prueba/mock
     * Útil para desarrollo y cuando hay error
     */
    private fun showMockData() {
        Logger.d("Mostrando datos de prueba")
        
        val mockArticles = mutableListOf<Article>()
        repeat(10) { index ->
            mockArticles.add(
                Article(
                    title = "Titular de la noticia ${index + 1}",
                    description = "Descripción de ejemplo para la noticia ${index + 1}. Este es un texto de prueba.",
                    url = "https://example.com/article-${index + 1}",
                    source = com.ejemplo.proyectomovil.data.model.Source(
                        name = "Fuente Ejemplo ${index + 1}"
                    ),
                    publishedAt = "2024-03-11T${String.format("%02d", 15 - index)}:00:00Z",
                    author = "Autor ${index + 1}",
                    urlToImage = null,
                    content = null
                )
            )
        }
        
        _articles.value = mockArticles
    }
}
