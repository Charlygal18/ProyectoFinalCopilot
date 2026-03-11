package com.ejemplo.proyectomovil.utils

import android.content.Context
import android.content.SharedPreferences

/**
 * Clase utilitaria para manejo de SharedPreferences
 * Facilita el almacenamiento y recuperación de datos locales
 */
class PreferencesManager(context: Context) {
    
    companion object {
        private const val PREFS_NAME = "proyecto_movil_prefs"
    }
    
    private val preferences: SharedPreferences =
        context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
    
    fun saveString(key: String, value: String) {
        preferences.edit().putString(key, value).apply()
    }
    
    fun getString(key: String, defaultValue: String = ""): String {
        return preferences.getString(key, defaultValue) ?: defaultValue
    }
    
    fun saveInt(key: String, value: Int) {
        preferences.edit().putInt(key, value).apply()
    }
    
    fun getInt(key: String, defaultValue: Int = 0): Int {
        return preferences.getInt(key, defaultValue)
    }
    
    fun saveBoolean(key: String, value: Boolean) {
        preferences.edit().putBoolean(key, value).apply()
    }
    
    fun getBoolean(key: String, defaultValue: Boolean = false): Boolean {
        return preferences.getBoolean(key, defaultValue)
    }
    
    fun removeKey(key: String) {
        preferences.edit().remove(key).apply()
    }
    
    fun clearAll() {
        preferences.edit().clear().apply()
    }
}
