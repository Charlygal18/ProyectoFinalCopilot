package com.inventario.karate;

import com.intuit.karate.junit4.Karate;
import org.junit.BeforeClass;
import org.junit.runner.RunWith;

/**
 * Test Runner para ejecutar todas las pruebas Karate de Inventario
 * Ejecuta todos los archivos .feature en src/test/resources/features
 */
@RunWith(Karate.class)
public class InventarioIT {

    @BeforeClass
    public static void beforeClass() {
        System.out.println("=== Iniciando pruebas de API REST de Inventario ===");
    }

}
