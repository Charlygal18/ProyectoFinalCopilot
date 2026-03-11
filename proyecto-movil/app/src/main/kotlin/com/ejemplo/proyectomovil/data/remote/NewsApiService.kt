package com.ejemplo.proyectomovil.data.remote

import com.ejemplo.proyectomovil.data.model.NewsApiResponse
import retrofit2.http.GET
import retrofit2.http.Query

/**
 * Servicio de API para conectar con NewsAPI
 * 
 * Documentación: https://newsapi.org/docs
 * 
 * Para usar:
 * 1. Registrarse en https://newsapi.org/
 * 2. Obtener una API key gratuita
 * 3. Configurar la API key en buildConfig o en ApiClient
 */
interface NewsApiService {
    
    /**
     * Obtiene los titulares principales
     * 
     * @param country Código de país (ej: "us", "es", "ar")
     * @param apiKey Tu API key de NewsAPI
     */
    @GET("v2/top-headlines")
    suspend fun getTopHeadlines(
        @Query("country") country: String = "us",
        @Query("apiKey") apiKey: String
    ): NewsApiResponse
    
    /**
     * Busca noticias por palabra clave
     * 
     * @param q Palabra clave de búsqueda
     * @param sortBy Ordenamiento: publishedAt, relevancy, popularity
     * @param apiKey Tu API key de NewsAPI
     */
    @GET("v2/everything")
    suspend fun searchNews(
        @Query("q") q: String,
        @Query("sortBy") sortBy: String = "publishedAt",
        @Query("apiKey") apiKey: String
    ): NewsApiResponse
    
    /**
     * Obtiene noticias filtradas por múltiples parámetros
     */
    @GET("v2/everything")
    suspend fun getNews(
        @Query("q") query: String,
        @Query("from") from: String? = null,
        @Query("to") to: String? = null,
        @Query("sortBy") sortBy: String = "publishedAt",
        @Query("language") language: String = "en",
        @Query("pageSize") pageSize: Int = 100,
        @Query("page") page: Int = 1,
        @Query("apiKey") apiKey: String
    ): NewsApiResponse
}
