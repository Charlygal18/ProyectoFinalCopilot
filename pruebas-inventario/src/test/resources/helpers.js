/**
 * Funciones auxiliares y reutilizables para las pruebas de Karate
 * Se puede importar en los archivos .feature con: * call read('classpath:helpers.js')
 */

/**
 * Crear un producto válido por defecto
 */
function crearProductoValido() {
  return {
    nombre: 'Producto Test ' + java.lang.System.currentTimeMillis(),
    descripcion: 'Producto de prueba',
    precio: 199.99,
    cantidad: 100,
    categoria: 'Electrónica',
    sku: 'SKU-' + java.lang.System.currentTimeMillis()
  };
}

/**
 * Validar estructura de respuesta exitosa
 */
function validarProductoResponse(response) {
  var expected = {
    id: '#number',
    nombre: '#string',
    descripcion: '#string',
    precio: '#number? > 0',
    cantidad: '#number? >= 0',
    categoria: '#string?',
    sku: '#string',
    fechaCreacion: '#string?',
    fechaActualizacion: '#string?'
  };
  return karate.match(response, expected);
}

/**
 * Validar error response
 */
function validarErrorResponse(response, codigoEsperado) {
  var expected = {
    codigo: codigoEsperado,
    mensaje: '#string',
    timestamp: '#string?',
    path: '#string?'
  };
  return karate.match(response, expected);
}

/**
 * Hacer espera (en milisegundos)
 */
function esperar(ms) {
  karate.log('Esperando ' + ms + 'ms');
  java.lang.Thread.sleep(ms);
}

/**
 * Generar SKU único
 */
function generarSkuUnico() {
  var timestamp = java.lang.System.currentTimeMillis();
  return 'SKU-' + timestamp;
}

/**
 * Log de información
 */
function logInfo(mensaje) {
  karate.log('INFO: ' + mensaje);
}

/**
 * Log de error
 */
function logError(mensaje) {
  karate.log('ERROR: ' + mensaje);
}
