package com.ejemplo.proyectomovil

import android.app.Application
import android.util.Log

class BaseApplication : Application() {

    override fun onCreate() {
        super.onCreate()
        Log.d("BaseApplication", "Aplicación iniciada")
        
        // Inicializa tus dependencias globales aquí
        initializeDependencies()
    }

    private fun initializeDependencies() {
        // Aquí irían inicializaciones de librerías como Hilt, Firebase, etc.
        Log.d("BaseApplication", "Dependencias inicializadas")
    }
}
