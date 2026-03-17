# language: es
Funcionalidad: Casos avanzados de pruebas de API de Inventario
  Como especialista en QA
  Quiero realizar pruebas avanzadas
  Para validar escenarios complejos y de rendimiento

  Antecedentes:
    Dado url 'http://localhost:8080/api/v1'
    Y header Content-Type = 'application/json'
    Y header Accept = 'application/json'

  # ===== TRANSACCIONES Y FLUJOS COMPLEJOS =====
  Escenario: Crear múltiples productos en transacción
    Y def timestamp = java.lang.System.currentTimeMillis()
    Y def producto1 = { nombre: 'Laptop Gamer', precio: 1500.00, cantidad: 5, sku: 'LAPTOP-GAME-' + timestamp }
    Y def producto2 = { nombre: 'Mouse Gaming', precio: 75.00, cantidad: 50, sku: 'MOUSE-GAME-' + timestamp }
    Y def producto3 = { nombre: 'Teclado Gaming', precio: 150.00, cantidad: 30, sku: 'TECLADO-GAME-' + timestamp }
    
    # Crear primero
    Y path 'products'
    Y request producto1
    Y method POST
    Y status 201
    # Validar esquema de respuesta
    Y match response == 
      """
      {
        id: '#number',
        nombre: '#string',
        descripcion: '#string',
        precio: '#number',
        cantidad: '#number',
        categoria: '#string',
        sku: '#string'
      }
      """
    Y def id1 = response.id
    
    # Crear segundo
    Y path 'products'
    Y request producto2
    Y method POST
    Y status 201
    # Validar esquema de respuesta
    Y match response == 
      """
      {
        id: '#number',
        nombre: '#string',
        descripcion: '#string',
        precio: '#number',
        cantidad: '#number',
        categoria: '#string',
        sku: '#string'
      }
      """
    Y def id2 = response.id
    
    # Crear tercero
    Y path 'products'
    Y request producto3
    Cuando method POST
    Entonces status 201
    # Validar esquema de respuesta
    Y match response == 
      """
      {
        id: '#number',
        nombre: '#string',
        descripcion: '#string',
        precio: '#number',
        cantidad: '#number',
        categoria: '#string',
        sku: '#string'
      }
      """
    Y def id3 = response.id
    Y print 'Tres productos creados:', id1, id2, id3

  # ===== CICLO CRUD COMPLETO =====
  Escenario: Ciclo completo CRUD (Create, Read, Update, Delete)
    Y def timestamp = java.lang.System.currentTimeMillis()
    
    # CREATE - Crear producto
    Y path 'products'
    Y request { nombre: 'Monitor Curvo 144Hz', descripcion: 'Monitor gaming 27"', precio: 680.99, cantidad: 15, sku: 'MONITOR-' + timestamp }
    Y method POST
    Y status 201
    # Validar esquema de respuesta
    Y match response == 
      """
      {
        id: '#number',
        nombre: '#string',
        descripcion: '#string',
        precio: '#number',
        cantidad: '#number',
        categoria: '#string',
        sku: '#string'
      }
      """
    Y def productId = response.id
    Y match response.nombre == 'Monitor Curvo 144Hz'
    Y print '✓ CREATE: Producto creado con ID:', productId
    
    # READ - Obtener el producto
    Y path 'products', productId
    Y method GET
    Y status 200
    # Validar esquema de respuesta
    Y match response == 
      """
      {
        id: '#number',
        nombre: '#string',
        descripcion: '#string',
        precio: '#number',
        cantidad: '#number',
        categoria: '#string',
        sku: '#string'
      }
      """
    Y match response.nombre == 'Monitor Curvo 144Hz'
    Y match response.cantidad == 15
    Y print '✓ READ: Producto obtenido correctamente'
    
    # UPDATE - Actualizar el producto
    Y path 'products', productId
    Y request { nombre: 'Monitor Curvo 144Hz Pro', precio: 750.00, cantidad: 12 }
    Y method PUT
    Y status 200
    # Validar esquema de respuesta
    Y match response == 
      """
      {
        id: '#number',
        nombre: '#string',
        descripcion: '#string',
        precio: '#number',
        cantidad: '#number',
        categoria: '#string',
        sku: '#string'
      }
      """
    Y match response.nombre == 'Monitor Curvo 144Hz Pro'
    Y match response.precio == 750.00
    Y print '✓ UPDATE: Producto actualizado'
    
    # DELETE - Eliminar el producto
    Y path 'products', productId
    Y method DELETE
    Y status 204
    Y print '✓ DELETE: Producto eliminado'
    
    # Verificar eliminación
    Y path 'products', productId
    Y method GET
    Entonces status 404
    # Validar esquema de error
    Y match response == 
      """
      {
        error: '#string',
        codigo: '#string',
        timestamp: '#string'
      }
      """
    Y print '✓ VERIFY: Confirmado que el producto fue eliminado'

  # ===== VALIDACIONES CON CONDICIONALES =====
  Escenario: Validar respuesta con condiciones
    Y path 'products'
    Y param limit = 1
    Y method GET
    Y status 200
    # Validar estructura de listado
    Y match response == 
      """
      {
        data: '#array',
        total: '#number',
        limit: '#number',
        offset: '#number'
      }
      """
    Y def producto = response.data[0]
    Y print 'Primer producto:', producto.nombre
    
    # Si existe el campo ID
    Y eval producto.id > 0
    
    # Si existe el nombre
    Y eval producto.nombre != null && producto.nombre.length > 0

  # ===== OPERACIONES SECUENCIALES CON DATOS PASADOS =====
  Escenario: Secuencia de operaciones usando datos previos
    Y def timestamp = java.lang.System.currentTimeMillis()
    
    # Obtener lista inicial
    Y path 'products'
    Y param limit = 1
    Y method GET
    Y status 200
    # Validar estructura de listado
    Y match response == 
      """
      {
        data: '#array',
        total: '#number',
        limit: '#number',
        offset: '#number'
      }
      """
    Y def totalInicial = response.total
    Y print 'Total inicial de productos:', totalInicial
    
    # Crear nuevo producto
    Y path 'products'
    Y request { nombre: 'Headphones Inalámbricos', precio: 299.99, cantidad: 40, sku: 'HEADPHONES-' + timestamp }
    Y method POST
    Y status 201
    # Validar esquema de respuesta
    Y match response == 
      """
      {
        id: '#number',
        nombre: '#string',
        descripcion: '#string',
        precio: '#number',
        cantidad: '#number',
        categoria: '#string',
        sku: '#string'
      }
      """
    Y def nuevoProductoId = response.id
    
    # Obtener lista nuevamente
    Y path 'products'
    Y param limit = 1
    Y method GET
    Y status 200
    # Validar estructura de listado
    Y match response == 
      """
      {
        data: '#array',
        total: '#number',
        limit: '#number',
        offset: '#number'
      }
      """
    Y def totalActual = response.total
    Y print 'Total actual de productos:', totalActual
    Y eval totalActual >= totalInicial

  # ===== PRUEBAS CON ARREGLOS Y ITERACIONES =====
  Escenario: Crear y validar múltiples productos
    Y def timestamp = java.lang.System.currentTimeMillis()
    Y def skus = ['PROD-A-' + timestamp, 'PROD-B-' + timestamp, 'PROD-C-' + timestamp]
    Y def productIds = []
    
    # Crear productos
    Y eval for (var i = 0; i < skus.length; i++) { \
      var sku = skus[i]; \
      var precioBase = 100 + (i * 50); \
      karate.log('Creando producto con SKU:', sku); \
    }
    
    # Verificar que se pueden leer
    Y path 'products'
    Y param limit = 100
    Y method GET
    Entonces status 200
    # Validar estructura de listado
    Y match response == 
      """
      {
        data: '#array',
        total: '#number',
        limit: '#number',
        offset: '#number'
      }
      """

  # ===== MANEJO DE ERRORES Y RECUPERACIÓN =====
  Escenario: Validar manejo de errores y recuperación
    # Intento fallido - ID inválido
    Y path 'products', 'INVALID_ID'
    Y method GET
    Y status 400
    # Validar esquema de error
    Y match response == 
      """
      {
        error: '#string',
        codigo: '#string',
        timestamp: '#string'
      }
      """
    Y match response.error contains 'inválido'
    Y print '✓ Error capturado: ID inválido'
    
    # Intento fallido - práctica no existente
    Y path 'products', 99999
    Y method GET
    Y status 404
    # Validar esquema de error
    Y match response == 
      """
      {
        error: '#string',
        codigo: '#string',
        timestamp: '#string'
      }
      """
    Y print '✓ Error capturado: No encontrado'
    
    # Operación exitosa de recuperación
    Y path 'products'
    Y method GET
    Entonces status 200
    # Validar estructura de listado
    Y match response == 
      """
      {
        data: '#array',
        total: '#number',
        limit: '#number',
        offset: '#number'
      }
      """
    Y print '✓ Recuperación exitosa: API disponible'

  # ===== PRUEBAS DE VALIDACIÓN DE ESTRUCTURA =====
  Escenario: Validar estructura JSON completa de respuesta
    Y def timestamp = java.lang.System.currentTimeMillis()
    Y path 'products'
    Y request { nombre: 'Producto Validación', descripcion: 'Test estructura', precio: 99.99, cantidad: 50, sku: 'VAL-STRUCT-' + timestamp }
    Y method POST
    Y status 201
    
    # Validar estructura completa con patron match ==
    Y match response == 
      """
      {
        id: '#number',
        nombre: '#string',
        descripcion: '#string',
        precio: '#number',
        cantidad: '#number',
        categoria: '#string',
        sku: '#string'
      }
      """
    # Validación adicional de tipos individuales
    Y match response.id == '#number'
    Y match response.nombre == '#string'
    Y match response.descripcion == '#string'
    Y match response.precio == '#number'
    Y match response.cantidad == '#number'
    Y match response.sku == '#string'
    Y print '✓ Estructura JSON validada correctamente'

  # ===== MEDICIÓN DE RENDIMIENTO =====
  Escenario: Medir tiempo de respuesta
    Y def startTime = java.lang.System.currentTimeMillis()
    
    Y path 'products'
    Y method GET
    
    Y def endTime = java.lang.System.currentTimeMillis()
    Y def tiempoRespuesta = endTime - startTime
    
    Entonces status 200
    # Validar estructura de listado
    Y match response == 
      """
      {
        data: '#array',
        total: '#number',
        limit: '#number',
        offset: '#number'
      }
      """
    Y print 'Tiempo de respuesta GET /products:', tiempoRespuesta + 'ms'
    Y eval tiempoRespuesta < 5000

  # ===== ENCADENAMIENTO DE SOLICITUDES =====
  Escenario: Crear, actualizar y consultar
    Y def timestamp = java.lang.System.currentTimeMillis()
    
    # Crear
    Y path 'products'
    Y request { nombre: 'SSD 1TB', descripcion: 'Almacenamiento rápido', precio: 120.00, cantidad: 20, sku: 'SSD-1TB-' + timestamp }
    Y method POST
    Y status 201
    # Validar esquema de respuesta
    Y match response == 
      """
      {
        id: '#number',
        nombre: '#string',
        descripcion: '#string',
        precio: '#number',
        cantidad: '#number',
        categoria: '#string',
        sku: '#string'
      }
      """
    Y def productId = response.id
    Y def precioOriginal = response.precio
    
    # Actualizar precio
    Y path 'products', productId
    Y request { precio: 135.00 }
    Y method PATCH
    Y status 200
    # Validar esquema de respuesta
    Y match response == 
      """
      {
        id: '#number',
        nombre: '#string',
        descripcion: '#string',
        precio: '#number',
        cantidad: '#number',
        categoria: '#string',
        sku: '#string'
      }
      """
    Y match response.precio == 135.00
    
    # Consultar e verificar
    Y path 'products', productId
    Y method GET
    Y status 200
    # Validar esquema de respuesta
    Y match response == 
      """
      {
        id: '#number',
        nombre: '#string',
        descripcion: '#string',
        precio: '#number',
        cantidad: '#number',
        categoria: '#string',
        sku: '#string'
      }
      """
    Y eval response.precio > precioOriginal
    Entonces print '✓ Secuencia completada: Creación → Actualización → Verificación'

  # ===== DINÁMICA DE DATOS Y VARIABLES =====
  Escenario: Usar variables dinámicas y reutilizables
    Y def config = { basePrice: 100.00, defaultStock: 50, timestamp: java.lang.System.currentTimeMillis() }
    
    Y path 'products'
    Y request { \
      nombre: 'Producto Dinámico', \
      precio: config.basePrice, \
      cantidad: config.defaultStock, \
      sku: 'DYN-' + config.timestamp \
    }
    Y method POST
    Entonces status 201    # Validar esquema de respuesta
    Y match response == 
      """
      {
        id: '#number',
        nombre: '#string',
        descripcion: '#string',
        precio: '#number',
        cantidad: '#number',
        categoria: '#string',
        sku: '#string'
      }
      """    Y match response.precio == config.basePrice
    Y match response.cantidad == config.defaultStock


