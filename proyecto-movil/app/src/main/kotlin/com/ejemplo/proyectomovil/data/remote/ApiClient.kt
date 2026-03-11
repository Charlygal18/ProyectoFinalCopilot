package com.ejemplo.proyectomovil.data.remote

import retrofit2.Retrofit
import retrofit2.converter.gson.GsonConverterFactory

/**
 * Objeto singleton para la configuración de Retrofit
 * Se usa para configurar y proporcionar instancias de servicios de API
 */
object ApiClient {
    
    // URL base de NewsAPI
    private const val BASE_URL = "https://newsapi.org/"
    
    // Tu API key de NewsAPI (Obtén la tuya en https://newsapi.org/register)
    // En producción, esto debería venir de BuildConfig o de un archivo de configuración seguro
    const val NEWS_API_KEY = "YOUR_NEWS_API_KEY_HERE"
    
    private val retrofit: Retrofit = Retrofit.Builder()
        .baseUrl(BASE_URL)
        .addConverterFactory(GsonConverterFactory.create())
        .build()
    
    /**
     * Servicio de NewsAPI
     */
    val newsApiService: NewsApiService = retrofit.create(NewsApiService::class.java)
}
