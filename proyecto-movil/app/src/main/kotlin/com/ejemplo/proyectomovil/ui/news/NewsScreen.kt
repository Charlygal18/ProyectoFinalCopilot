package com.ejemplo.proyectomovil.ui.news

import android.content.Context
import android.util.AttributeSet
import android.view.View
import android.widget.ProgressBar
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.material3.*
import androidx.compose.runtime.Composable
import androidx.compose.runtime.collectAsState
import androidx.compose.runtime.getValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.lifecycle.viewmodel.compose.viewModel
import com.ejemplo.proyectomovil.data.model.Article

/**
 * Composable para mostrar la lista de noticias con Jetpack Compose
 * 
 * Este es un equivalente a SwiftUI de NewsView usando Jetpack Compose.
 * Integra el NewsViewModel y muestra:
 * - ProgressView mientras carga
 * - Lista de artículos
 * - Mensaje de error si ocurre
 */
@Composable
fun NewsScreen(
    viewModel: NewsViewModel = viewModel()
) {
    // Observar el estado del ViewModel
    val articles by viewModel.articles.collectAsState()
    val isLoading by viewModel.isLoading.collectAsState()
    val errorMessage by viewModel.errorMessage.collectAsState()
    
    // Cargar noticias al iniciar
    androidx.compose.runtime.LaunchedEffect(Unit) {
        viewModel.loadTopHeadlines()
    }
    
    Box(
        modifier = Modifier
            .fillMaxSize()
            .background(MaterialTheme.colorScheme.background)
    ) {
        when {
            // Mostrar ProgressView si está cargando
            isLoading -> {
                CircularProgressIndicator(
                    modifier = Modifier.align(Alignment.Center),
                    color = MaterialTheme.colorScheme.primary
                )
            }
            
            // Mostrar error si hay
            errorMessage != null -> {
                Column(
                    modifier = Modifier
                        .align(Alignment.Center)
                        .padding(16.dp),
                    horizontalAlignment = Alignment.CenterHorizontally
                ) {
                    Text(
                        text = "Error",
                        fontSize = 20.sp,
                        fontWeight = FontWeight.Bold,
                        color = MaterialTheme.colorScheme.error
                    )
                    Spacer(modifier = Modifier.height(8.dp))
                    Text(
                        text = errorMessage ?: "Ha ocurrido un error desconocido",
                        fontSize = 14.sp,
                        color = MaterialTheme.colorScheme.onSurface,
                        modifier = Modifier.padding(horizontal = 16.dp)
                    )
                }
            }
            
            // Mostrar lista de artículos
            articles.isNotEmpty() -> {
                LazyColumn(
                    modifier = Modifier.fillMaxSize(),
                    contentPadding = PaddingValues(16.dp),
                    verticalArrangement = Arrangement.spacedBy(8.dp)
                ) {
                    items(articles) { article ->
                        NewsArticleCard(article)
                    }
                }
            }
            
            // Mostrar mensaje cuando no hay artículos
            else -> {
                Text(
                    text = "No hay artículos disponibles",
                    modifier = Modifier.align(Alignment.Center),
                    fontSize = 16.sp,
                    color = MaterialTheme.colorScheme.onSurface
                )
            }
        }
    }
}

/**
 * Tarjeta individual de un artículo
 */
@Composable
fun NewsArticleCard(article: Article) {
    Card(
        modifier = Modifier
            .fillMaxWidth()
            .padding(vertical = 4.dp),
        colors = CardDefaults.cardColors(
            containerColor = MaterialTheme.colorScheme.surface
        ),
        elevation = CardDefaults.cardElevation(defaultElevation = 2.dp)
    ) {
        Column(
            modifier = Modifier
                .fillMaxWidth()
                .padding(16.dp)
        ) {
            // Título
            Text(
                text = article.title,
                fontSize = 16.sp,
                fontWeight = FontWeight.Bold,
                color = MaterialTheme.colorScheme.onSurface,
                maxLines = 2
            )
            
            Spacer(modifier = Modifier.height(8.dp))
            
            // Descripción
            Text(
                text = article.description ?: "Sin descripción",
                fontSize = 14.sp,
                color = MaterialTheme.colorScheme.onSurfaceVariant,
                maxLines = 2
            )
            
            Spacer(modifier = Modifier.height(8.dp))
            
            // Fuente y fecha
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.SpaceBetween
            ) {
                Text(
                    text = article.source.name,
                    fontSize = 12.sp,
                    color = MaterialTheme.colorScheme.onSurfaceVariant
                )
                
                Text(
                    text = formatDate(article.publishedAt),
                    fontSize = 12.sp,
                    color = MaterialTheme.colorScheme.onSurfaceVariant
                )
            }
        }
    }
}

/**
 * Formatea la fecha ISO8601 a un formato legible
 */
private fun formatDate(dateString: String): String {
    return if (dateString.contains("T")) {
        dateString.substring(0, 10)
    } else {
        dateString
    }
}

// ====================================================================
// Preview para Compose
// ====================================================================

@androidx.compose.ui.tooling.preview.Preview(showBackground = true)
@Composable
private fun PreviewNewsScreen() {
    NewsScreen()
}

@androidx.compose.ui.tooling.preview.Preview(showBackground = true)
@Composable
private fun PreviewNewsArticleCard() {
    NewsArticleCard(
        Article(
            title = "Headline of the news",
            description = "Description of the news",
            url = "https://example.com",
            source = com.ejemplo.proyectomovil.data.model.Source(name = "BBC News"),
            publishedAt = "2024-03-11T15:30:00Z"
        )
    )
}
