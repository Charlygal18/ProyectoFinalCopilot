package com.ejemplo.proyectomovil.domain.model

/**
 * Modelo para representar una noticia
 */
data class NewsItem(
    val id: Int,
    val title: String,
    val description: String = "",
    val timestamp: String = ""
)
