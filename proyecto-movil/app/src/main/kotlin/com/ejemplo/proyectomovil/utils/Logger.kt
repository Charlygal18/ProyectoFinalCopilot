package com.ejemplo.proyectomovil.utils

import android.content.Context
import android.util.Log

/**
 * Clase utilitaria para logging
 * Proporciona métodos de conveniencia para logging
 */
object Logger {
    
    private const val TAG = "ProyectoMovil"
    private var isDebugMode = true
    
    fun setDebugMode(debug: Boolean) {
        isDebugMode = debug
    }
    
    fun d(message: String) {
        if (isDebugMode) {
            Log.d(TAG, message)
        }
    }
    
    fun i(message: String) {
        if (isDebugMode) {
            Log.i(TAG, message)
        }
    }
    
    fun w(message: String) {
        if (isDebugMode) {
            Log.w(TAG, message)
        }
    }
    
    fun e(message: String, throwable: Throwable? = null) {
        if (isDebugMode) {
            Log.e(TAG, message, throwable)
        }
    }
}
