# language: es
Funcionalidad: Gestión de Productos - API REST
  Como usuario de la API
  Quiero gestionar productos en el inventario
  Para mantener un control centralizado de los productos

  Antecedentes:
    Dado url 'http://localhost:8080/api/v1'
    Y header Content-Type = 'application/json'
    Y header Accept = 'application/json'

  # ===== CASO 1: Crear un producto exitosamente =====
  Escenario: Crear un producto con todos los datos válidos
    Y path 'products'
    Y request { nombre: 'Laptop Dell XPS 13', descripcion: 'Laptop de 13 pulgadas', precio: 1299.99, cantidad: 50, categoria: 'Electrónica', sku: 'DELL-XPS-13-2024' }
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
    Y match response.id > 0
    Y match response.nombre == 'Laptop Dell XPS 13'
    Y match response.cantidad == 50
    Y def productoId = response.id

  # ===== CASO 2: Crear un producto con datos inválidos =====
  Escenario: Intentar crear un producto sin nombre
    Y path 'products'
    Y request { descripcion: 'Laptop de 13 pulgadas', precio: 1299.99, cantidad: 50 }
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
    Y print 'Error esperado:', response.error

  Escenario: Intentar crear un producto con precio negativo
    Y path 'products'
    Y request { nombre: 'Producto Defectuoso', descripcion: 'Producto con error', precio: -100.00, cantidad: 10 }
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
    Y match response.error contains 'mayor'

  Escenario: Intentar crear un producto con cantidad negativa
    Y path 'products'
    Y request { nombre: 'Monitor Samsung', descripcion: 'Monitor 27 pulgadas', precio: 350.00, cantidad: -5 }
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

  Escenario: Intentar crear un producto con SKU duplicado
    # Crear primera producto
    Y path 'products'
    Y request { nombre: 'iPhone 15 Pro', descripcion: 'Smartphone Apple', precio: 1199.99, cantidad: 25, sku: 'IPHONE-15-PRO' }
    Y method POST
    Y status 201
    
    # Intentar crear segundo producto con mismo SKU
    Y path 'products'
    Y request { nombre: 'iPhone 15 Pro Max', descripcion: 'Smartphone Apple', precio: 1299.99, cantidad: 20, sku: 'IPHONE-15-PRO' }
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
    Y match response.error contains 'SKU'

  # ===== CASO 3: Obtener un producto por su ID =====
  Escenario: Obtener un producto existente por ID
    # Primero crear un producto
    Y path 'products'
    Y request { nombre: 'Producto Test', descripcion: 'Para probar GET', precio: 99.99, cantidad: 100, sku: 'TEST-001' }
    Y method POST
    Y status 201
    Y def productId = response.id
    
    # Luego obtenerlo
    Y path 'products', productId
    Cuando method GET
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
    Y match response.nombre == 'Producto Test'
    Y match response.precio == 99.99
    Y match response.cantidad == 100
    Y match response.sku == 'TEST-001'

  # ===== CASO 4: Obtener un producto con ID inexistente =====
  Escenario: Intentar obtener un producto con ID que no existe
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

  Escenario: Intentar obtener un producto con formato de ID inválido
    Y path 'products', 'abc-123'
    Cuando method GET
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
    Y match response.error contains 'inválido'

  # ===== CASO 5: Actualizar un producto existente =====
  Escenario: Actualizar un producto existente correctamente
    # Crear producto
    Y path 'products'
    Y request { nombre: 'Laptop Original', descripcion: 'Original', precio: 1000.00, cantidad: 30, sku: 'LAPTOP-ORIG' }
    Y method POST
    Y status 201
    Y def productId = response.id
    
    # Actualizar
    Y path 'products', productId
    Y request { nombre: 'Laptop Actualizada', precio: 1100.00, cantidad: 25 }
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
    Y match response.nombre == 'Laptop Actualizada'
    Y match response.precio == 1100.00
    Y match response.cantidad == 25

  Escenario: Actualizar un producto con datos inválidos
    # Crear producto
    Y path 'products'
    Y request { nombre: 'Producto', descripcion: 'Test', precio: 100.00, cantidad: 10, sku: 'PROD-001' }
    Y method POST
    Y status 201
    Y def productId = response.id
    
    # Intentar actualizar con precio negativo
    Y path 'products', productId
    Y request { precio: -500.00 }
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

  Escenario: Intentar actualizar un producto inexistente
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
    Y match response.error contains 'encontrado'

  # ===== CASO 6: Eliminar un producto =====
  Escenario: Eliminar un producto exitosamente
    # Crear producto
    Y path 'products'
    Y request { nombre: 'Producto a Eliminar', descripcion: 'Será eliminado', precio: 50.00, cantidad: 5, sku: 'DELETE-TEST' }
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

  Escenario: Intentar eliminar un producto inexistente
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
    Y match response.error contains 'encontrado'

  Escenario: Eliminar múltiples productos consecutivamente
    # Crear 3 productos
    Y path 'products'
    Y request { nombre: 'Producto 1', precio: 100.00, cantidad: 10, sku: 'MULTI-1' }
    Y method POST
    Y status 201
    Y def id1 = response.id
    
    Y path 'products'
    Y request { nombre: 'Producto 2', precio: 200.00, cantidad: 20, sku: 'MULTI-2' }
    Y method POST
    Y status 201
    Y def id2 = response.id
    
    Y path 'products'
    Y request { nombre: 'Producto 3', precio: 300.00, cantidad: 30, sku: 'MULTI-3' }
    Y method POST
    Y status 201
    Y def id3 = response.id
    
    # Eliminar todos
    Y path 'products', id1
    Y method DELETE
    Y status 204
    
    Y path 'products', id2
    Y method DELETE
    Y status 204
    
    Y path 'products', id3
    Y method DELETE
    Entonces status 204
    
    # Verificar que no existen
    Y path 'products', id1
    Y method GET
    Y status 404
    
    Y path 'products', id2
    Y method GET
    Y status 404
    
    Y path 'products', id3
    Y method GET
    Entonces status 404
