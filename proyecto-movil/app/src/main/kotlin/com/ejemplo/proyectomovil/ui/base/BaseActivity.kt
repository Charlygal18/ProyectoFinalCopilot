package com.ejemplo.proyectomovil.ui.base

import android.os.Bundle
import androidx.appcompat.app.AppCompatActivity
import com.ejemplo.proyectomovil.utils.Logger

/**
 * Activity base que proporciona funcionalidades comunes
 * Todos los Activities deberían extender de esta clase
 */
abstract class BaseActivity : AppCompatActivity() {
    
    protected open fun setActivityName() = this::class.java.simpleName
    
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        Logger.d("${setActivityName()} - onCreate()")
    }
    
    override fun onStart() {
        super.onStart()
        Logger.d("${setActivityName()} - onStart()")
    }
    
    override fun onResume() {
        super.onResume()
        Logger.d("${setActivityName()} - onResume()")
    }
    
    override fun onPause() {
        super.onPause()
        Logger.d("${setActivityName()} - onPause()")
    }
    
    override fun onStop() {
        super.onStop()
        Logger.d("${setActivityName()} - onStop()")
    }
    
    override fun onDestroy() {
        super.onDestroy()
        Logger.d("${setActivityName()} - onDestroy()")
    }
}
