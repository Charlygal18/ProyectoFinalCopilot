package com.ejemplo.proyectomovil.domain.model

import com.google.gson.annotations.SerializedName

/**
 * Modelo que representa una fuente de noticias
 */
data class Source(
    @SerializedName("id")
    val id: String? = null,
    @SerializedName("name")
    val name: String = ""
)

/**
 * Modelo que representa un artículo de noticia
 * Se usa para deserializar la respuesta de NewsAPI
 */
data class Article(
    @SerializedName("source")
    val source: Source = Source(),
    
    @SerializedName("author")
    val author: String? = null,
    
    @SerializedName("title")
    val title: String = "",
    
    @SerializedName("description")
    val description: String? = null,
    
    @SerializedName("url")
    val url: String = "",
    
    @SerializedName("urlToImage")
    val urlToImage: String? = null,
    
    @SerializedName("publishedAt")
    val publishedAt: String = "",
    
    @SerializedName("content")
    val content: String? = null
)

/**
 * Modelo para la respuesta de la API de NewsAPI
 */
data class NewsApiResponse(
    @SerializedName("status")
    val status: String = "",
    
    @SerializedName("totalResults")
    val totalResults: Int = 0,
    
    @SerializedName("articles")
    val articles: List<Article> = emptyList()
)
