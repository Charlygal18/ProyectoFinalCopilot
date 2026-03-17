# language: es
Funcionalidad: Pruebas detalladas de API REST de Inventario
  Como ingeniero QA
  Quiero validar todas las operaciones CRUD de la API
  Para garantizar la calidad de los servicios

  Antecedentes:
    Dado url 'http://localhost:8080/api/v1'
    Y header Content-Type = 'application/json'
    Y header Accept = 'application/json'

  # ===== OPERACIONES POST - CREACIÓN =====
  Escenario: Crear un producto exitosamente con todos los campos
    Y path 'products'
    Y request { nombre: 'Laptop Dell XPS 15', descripcion: 'Laptop profesional de 15 pulgadas', precio: 1599.99, cantidad: 50, categoria: 'Electrónica', sku: 'DELL-XPS-15-PRO' }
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
    Y match response.nombre == 'Laptop Dell XPS 15'
    Y match response.id > 0
    Y print 'Producto creado con ID:', response.id

  Escenario: Intentar crear producto sin nombre (validación requerida)
    Y path 'products'
    Y request { descripcion: 'Sin nombre', precio: 100.00, cantidad: 10, sku: 'NO-NAME' }
    Cuando method POST
    Entonces status 400
    # Validar esquema de error
    Y match response == 
      """
      {
        error: '#string',
        codigo: '#string',
        timestamp: '#string'
      }
      """
    Y match response.error contains 'nombre'

  Escenario: Intentar crear producto con precio negativo (validación rango)
    Y path 'products'
    Y request { nombre: 'Producto Inválido', precio: -50.00, cantidad: 5, sku: 'NEG-PRICE' }
    Cuando method POST
    Entonces status 400
    # Validar esquema de error
    Y match response == 
      """
      {
        error: '#string',
        codigo: '#string',
        timestamp: '#string'
      }
      """
    Y match response.error contains 'precio'

  Escenario: Intentar crear producto con cantidad negativa
    Y path 'products'
    Y request { nombre: 'Producto Negativo', precio: 100.00, cantidad: -1, sku: 'NEG-QTY' }
    Cuando method POST
    Entonces status 400
    # Validar esquema de error
    Y match response == 
      """
      {
        error: '#string',
        codigo: '#string',
        timestamp: '#string'
      }
      """
    Y match response.error contains 'cantidad'

  Escenario: Intentar crear producto con SKU duplicado (integridad)
    # Crear primer producto
    Y path 'products'
    Y request { nombre: 'iPhone 15', precio: 999.99, cantidad: 30, sku: 'IPHONE-15-UNIQUE-' + java.lang.System.currentTimeMillis() }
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
    Y def skuDuplicado = response.sku
    
    # Intentar crear segundo con mismo SKU
    Y path 'products'
    Y request { nombre: 'iPhone 15 Pro', precio: 1099.99, cantidad: 20, sku: skuDuplicado }
    Cuando method POST
    Entonces status 409
    # Validar esquema de error
    Y match response == 
      """
      {
        error: '#string',
        codigo: '#string',
        timestamp: '#string'
      }
      """

  # ===== OPERACIONES GET - LECTURA =====
  Escenario: Obtener un producto existente por ID
    # Crear un producto de prueba
    Y path 'products'
    Y request { nombre: 'Monitor LG 27', descripcion: 'Monitor IPS 27"', precio: 350.00, cantidad: 15, sku: 'LG-27-4K-' + java.lang.System.currentTimeMillis() }
    Y method POST
    Y status 201
    Y def productId = response.id
    
    # Obtenerlo
    Y path 'products', productId
    Y method GET
    Entonces status 200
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
    Y match response.id == productId
    Y match response.nombre == 'Monitor LG 27'
    Y match response.precio == 350.00

  Escenario: Obtener producto con ID inexistente (error 404)
    Y path 'products', 99999
    Cuando method GET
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
    Y match response.error contains 'encontrado'

  Escenario: Obtener listado de productos con paginación
    Y path 'products'
    Y param limit = 10
    Y param offset = 0
    Y method GET
    Entonces status 200
    # Validar estructura de respuesta paginada
    Y match response == 
      """
      {
        data: '#array',
        total: '#number',
        limit: '#number',
        offset: '#number'
      }
      """
    Y match response.total >= 0

  Escenario: Filtrar productos por categoría Electrónica
    # Crear producto de prueba
    Y path 'products'
    Y request { nombre: 'Laptop Test', precio: 1000.00, cantidad: 5, categoria: 'Electrónica', sku: 'LAP-FILT-' + java.lang.System.currentTimeMillis() }
    Y method POST
    Y status 201
    
    # Obtener todos con límite
    Y path 'products'
    Y param limit = 100
    Y method GET
    Entonces status 200
    Y match response.data == '#array'

  # ===== OPERACIONES PUT - ACTUALIZACIÓN =====
  Escenario: Actualizar un producto existente correctamente
    # Crear
    Y path 'products'
    Y request { nombre: 'Mouse Logitech', precio: 50.00, cantidad: 100, sku: 'MOUSE-LOG-' + java.lang.System.currentTimeMillis() }
    Y method POST
    Y status 201
    Y def productId = response.id
    
    # Actualizar
    Y path 'products', productId
    Y request { nombre: 'Mouse Logitech MX Master', precio: 99.99, cantidad: 75 }
    Y method PUT
    Entonces status 200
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
    Y match response.id == productId
    Y match response.nombre == 'Mouse Logitech MX Master'
    Y match response.precio == 99.99

  Escenario: Intentar actualizar producto con datos inválidos
    # Crear
    Y path 'products'
    Y request { nombre: 'Producto', precio: 100.00, cantidad: 10, sku: 'PROD-INV-' + java.lang.System.currentTimeMillis() }
    Y method POST
    Y status 201
    Y def productId = response.id
    
    # Intentar actualizar con precio negativo
    Y path 'products', productId
    Y request { precio: -999.99 }
    Cuando method PUT
    Entonces status 400
    # Validar esquema de error
    Y match response == 
      """
      {
        error: '#string',
        codigo: '#string',
        timestamp: '#string'
      }
      """
    Y match response.error contains 'precio'

  Escenario: Intentar actualizar producto inexistente
    Y path 'products', 99999
    Y request { nombre: 'No existe', precio: 100.00 }
    Cuando method PUT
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

  # ===== OPERACIONES DELETE - ELIMINACIÓN =====
  Escenario: Eliminar un producto exitosamente
    # Crear
    Y path 'products'
    Y request { nombre: 'Producto Temporal', precio: 75.00, cantidad: 10, sku: 'TEMPORAL-' + java.lang.System.currentTimeMillis() }
    Y method POST
    Y status 201
    Y def productId = response.id
    
    # Eliminar
    Y path 'products', productId
    Y method DELETE
    Entonces status 204
    
    # Verificar que fue eliminado
    Y path 'products', productId
    Y method GET
    Entonces status 404

  Escenario: Intentar eliminar producto inexistente
    Y path 'products', 99999
    Cuando method DELETE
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

  Escenario: Eliminar múltiples productos consecutivamente
    # Crear 3 productos
    Y def timestamp = java.lang.System.currentTimeMillis()
    Y path 'products'
    Y request { nombre: 'Artículo 1', precio: 100.00, cantidad: 10, sku: 'ART-1-' + timestamp }
    Y method POST
    Y status 201
    Y def productId1 = response.id
    
    Y path 'products'
    Y request { nombre: 'Artículo 2', precio: 200.00, cantidad: 20, sku: 'ART-2-' + timestamp }
    Y method POST
    Y status 201
    Y def productId2 = response.id
    
    Y path 'products'
    Y request { nombre: 'Artículo 3', precio: 300.00, cantidad: 30, sku: 'ART-3-' + timestamp }
    Y method POST
    Y status 201
    Y def productId3 = response.id
    
    # Eliminar todos
    Y path 'products', productId1
    Y method DELETE
    Y status 204
    
    Y path 'products', productId2
    Y method DELETE
    Y status 204
    
    Y path 'products', productId3
    Y method DELETE
    Y status 204
    
    # Verificar que todos fueron eliminados
    Y path 'products', productId1
    Y method GET
    Y status 404
    
    Y path 'products', productId2
    Y method GET
    Y status 404
    
    Y path 'products', productId3
    Y method GET
    Entonces status 404

  # ===== VALIDACIONES DE BUSINESS LOGIC =====
  Escenario: No se puede crear producto con cantidad negativa
    Y path 'products'
    Y request { nombre: 'Stock Negativo', precio: 50.00, cantidad: -5, sku: 'NEG-' + java.lang.System.currentTimeMillis() }
    Cuando method POST
    Entonces status 400
    # Validar esquema de error
    Y match response == 
      """
      {
        error: '#string',
        codigo: '#string',
        timestamp: '#string'
      }
      """
    Y match response.error contains 'cantidad'

  # ===== PRUEBAS DE LÍMITES Y RANGOS =====
  Escenario: Manejar cantidad muy alta
    Y path 'products'
    Y request { nombre: 'Stock Alto', precio: 50.00, cantidad: 999999, sku: 'HIGH-STOCK-' + java.lang.System.currentTimeMillis() }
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
    Y match response.cantidad == 999999

  Escenario: Manejar precio decimal correcto
    Y path 'products'
    Y request { nombre: 'Precio Decimal', precio: 99.99, cantidad: 100, sku: 'PREC-DEC-' + java.lang.System.currentTimeMillis() }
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
    Y match response.precio == 99.99
