package com.ejemplo.proyectomovil.ui.base

import androidx.lifecycle.ViewModel
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.Job
import kotlin.coroutines.CoroutineContext

/**
 * ViewModel base que proporciona manejo automático de Coroutines
 * Todos los ViewModels deberían extender de esta clase
 */
open class BaseViewModel : ViewModel(), CoroutineScope {
    
    private val job = Job()
    
    override val coroutineContext: CoroutineContext
        get() = job + Dispatchers.Main
    
    override fun onCleared() {
        super.onCleared()
        job.cancel()
    }
}
