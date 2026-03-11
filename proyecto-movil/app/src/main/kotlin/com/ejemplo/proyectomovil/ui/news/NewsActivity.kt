package com.ejemplo.proyectomovil.ui.news

import android.os.Bundle
import android.view.View
import androidx.activity.viewModels
import androidx.lifecycle.lifecycleScope
import androidx.recyclerview.widget.LinearLayoutManager
import com.ejemplo.proyectomovil.databinding.ActivityNewsBinding
import com.ejemplo.proyectomovil.ui.adapter.NewsAdapter
import com.ejemplo.proyectomovil.ui.base.BaseActivity
import com.ejemplo.proyectomovil.utils.Logger
import kotlinx.coroutines.flow.collect

/**
 * Activity que muestra una lista de noticias usando MVVM
 * 
 * Integración con NewsViewModel:
 * 1. Se obtienen los artículos del ViewModel
 * 2. Se observan cambios en el estado (loading, articles, error)
 * 3. Se muestra ProgressView mientras carga
 * 4. Se actualiza el adapter cuando hay nuevos artículos
 */
class NewsActivity : BaseActivity() {

    // MARK: - Properties
    
    private lateinit var binding: ActivityNewsBinding
    private lateinit var newsAdapter: NewsAdapter
    
    /**
     * ViewModel para gestionar el estado de las noticias
     * @StateObject en SwiftUI equivalente
     */
    private val viewModel: NewsViewModel by viewModels()

    // MARK: - Lifecycle
    
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        
        binding = ActivityNewsBinding.inflate(layoutInflater)
        setContentView(binding.root)
        
        setupRecyclerView()
        observeViewModel()
        loadNews()
    }

    // MARK: - Setup
    
    /**
     * Configura el RecyclerView con el adapter
     */
    private fun setupRecyclerView() {
        binding.rvNews.apply {
            layoutManager = LinearLayoutManager(this@NewsActivity)
            newsAdapter = NewsAdapter(
                newsList = emptyList(),
                onNewsClick = { article ->
                    Logger.d("Noticia seleccionada: ${article.title}")
                    // Aquí puedes navegar a un DetailActivity
                }
            )
            adapter = newsAdapter
        }
    }
    
    /**
     * Observa los cambios del ViewModel
     * Reacciona a cambios en articles, isLoading y errorMessage
     */
    private fun observeViewModel() {
        lifecycleScope.launchWhenStarted {
            // Observar si está cargando (mostrar ProgressView)
            viewModel.isLoading.collect { isLoading ->
                binding.progressBar.visibility = if (isLoading) View.VISIBLE else View.GONE
                Logger.d("Loading state: $isLoading")
            }
        }
        
        lifecycleScope.launchWhenStarted {
            // Observar lista de artículos
            viewModel.articles.collect { articles ->
                if (articles.isNotEmpty()) {
                    Logger.d("Actualizando UI con ${articles.size} artículos")
                    
                    // Actualizar adapter con nuevos artículos
                    newsAdapter = NewsAdapter(articles) { article ->
                        Logger.d("Artículo clickeado: ${article.title}")
                    }
                    binding.rvNews.adapter = newsAdapter
                    
                    // Ocultar mensaje de error
                    binding.tvError.visibility = View.GONE
                }
            }
        }
        
        lifecycleScope.launchWhenStarted {
            // Observar mensajes de error
            viewModel.errorMessage.collect { errorMessage ->
                if (errorMessage != null) {
                    Logger.e("Error: $errorMessage")
                    binding.tvError.apply {
                        text = errorMessage
                        visibility = View.VISIBLE
                    }
                }
            }
        }
    }

    /**
     * Carga las noticias llamando al ViewModel
     * El ViewModel se encarga de:
     * 1. Mostrar ProgressView (isLoading = true)
     * 2. Llamar al NewsService
     * 3. Actualizar articles
     * 4. Ocultar ProgressView (isLoading = false)
     * 5. Mostrar error si ocurre
     */
    private fun loadNews() {
        Logger.d("🔄 Iniciando carga de noticias desde el ViewModel")
        
        // El ViewModel se encarga de TODO
        viewModel.loadTopHeadlines(country = "us")
    }

    /**
     * Recargar noticias (útil para pull-to-refresh)
     */
    fun reloadNews() {
        Logger.d("🔄 Recargando noticias")
        viewModel.clear()
        loadNews()
    }

    /**
     * Buscar noticias por palabra clave
     */
    fun searchNews(query: String) {
        if (query.isNotBlank()) {
            Logger.d("🔍 Buscando: $query")
            viewModel.searchNews(query)
        }
    }
}
