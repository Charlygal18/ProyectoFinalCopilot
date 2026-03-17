/**
 * Configuración global de Karate
 * Este archivo se ejecuta antes de todas las pruebas
 */

function fn() {
  var env = karate.env; // get java system property 'karate.env'
  
  var config = {
    // URL Base de la API
    baseUrl: 'http://localhost:8080/api/v1',
    
    // Tiempos de espera
    connectTimeout: 5000,
    readTimeout: 10000,
    
    // Encabezados por defecto
    appId: 'karate-tests',
    appVersion: '1.0.0'
  };

  // Configuración según el ambiente
  if (env == 'dev') {
    config.baseUrl = 'http://localhost:8080/api/v1';
  } else if (env == 'staging') {
    config.baseUrl = 'http://staging.inventario.local:8080/api/v1';
  } else if (env == 'prod') {
    config.baseUrl = 'http://api.inventario.com/api/v1';
  } else {
    // Por defecto: ambiente local para desarrollo
    config.baseUrl = 'http://localhost:8080/api/v1';
  }

  // Mostrar configuración actual
  karate.log('Ambiente:', env || 'default');
  karate.log('Base URL:', config.baseUrl);

  return config;
}
