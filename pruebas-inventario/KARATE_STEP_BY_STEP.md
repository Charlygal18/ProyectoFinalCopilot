# 🔨 Guía Paso a Paso - Karate Inventory API

## Estructura de un Escenario Karate

Aquí mostramos cómo se estructura cada parte de un escenario en Karate:

### Patrón General

```gherkin
Funcionalidad: [Descripción]
  Antecedentes:
    Dado url [URL_BASE]           ← Define servidor
    Y header [HEADER_NAME] = [VALUE]
    
  Escenario: [Descripción]
    Y path [RUTA]                 ← Define endpoint
    Y request [PAYLOAD]           ← Define datos de entrada
    Cuando method [HTTP_METHOD]   ← Ejecuta solicitud
    Entonces status [CÓDIGO_HTTP] ← Valida respuesta
    Y match [EXPRESIÓN]           ← Valida contenido
    Y def [VARIABLE] = [VALOR]    ← Guarda datos
```

---

## Ejemplos Detallados

### Ejemplo 1: POST - Crear Producto

```gherkin
Funcionalidad: Crear productos en inventario

  Antecedentes:
    Dado url 'http://localhost:8080/api/v1'
    Y header Content-Type = 'application/json'

  Escenario: Crear un producto exitosamente
    # PASO 1: Definir ruta
    Y path 'products'
    
    # PASO 2: Crear payload (datos a enviar)
    Y request {
      nombre: 'Laptop Dell XPS 13',
      descripcion: 'Laptop de 13 pulgadas',
      precio: 1299.99,
      cantidad: 50,
      categoria: 'Electrónica',
      sku: 'DELL-XPS-13-2024'
    }
    
    # PASO 3: Ejecutar solicitud POST
    Cuando method POST
    
    # PASO 4: Validar código HTTP (201 = Created)
    Entonces status 201
    
    # PASO 5: Validar propiedades de respuesta
    Y match response.id > 0
    Y match response.nombre == 'Laptop Dell XPS 13'
    Y match response.precio == 1299.99
    
    # PASO 6: Guardar ID para usar después
    Y def productId = response.id
```

**Explicación:**
- `path` → Define la ruta del endpoint
- `request` → El JSON que se envía al servidor
- `method POST` → Ejecuta HTTP POST
- `status 201` → Espera código 201 (creado exitosamente)
- `match` → Valida que la respuesta contenga los valores esperados

---

### Ejemplo 2: GET - Obtener Producto por ID

```gherkin
  Escenario: Obtener un producto por su ID
    # PASO 1: Usar el ID guardado del escenario anterior
    Y path 'products', productId
    
    # PASO 2: GET no necesita request body
    Cuando method GET
    
    # PASO 3: Validar código HTTP (200 = OK)
    Entonces status 200
    
    # PASO 4: Validar estructura de objeto
    Y match response.id == productId
    Y match response.nombre == 'Laptop Dell XPS 13'
    Y match response.precio == 1299.99
    Y match response.cantidad == 50
```

**Explicación:**
- `path 'products', productId` → Construye la URL `/products/123`
- GET no envía `request` (no hay body)
- `status 200` → Éxito: el producto existe
- `match` validaciones exactas de valores

---

### Ejemplo 3: GET - Manejo de Error (404)

```gherkin
  Escenario: Intentar obtener un producto que no existe
    # PASO 1: Usar un ID que sabemos no existe
    Y path 'products', 99999
    
    Cuando method GET
    
    # PASO 2: Esperar error 404 (Not Found)
    Entonces status 404
    
    # PASO 3: Validar mensaje de error
    Y match response.error contains 'encontrado'
    Y print 'Error esperado capturado:', response.error
```

**Explicación:**
- `path 'products', 99999` → URL que apunta a producto inexistente
- `status 404` → El servidor responde "No encontrado"
- `contains` → Validar que el error contiene cierta palabra

---

### Ejemplo 4: PUT - Actualizar Producto

```gherkin
  Escenario: Actualizar un producto existente
    # PASO 1: Actualizar usando el productId del escenario anterior
    Y path 'products', productId
    
    # PASO 2: Datos a actualizar (puede ser parcial)
    Y request {
      nombre: 'Laptop Dell XPS 15',
      precio: 1599.99,
      cantidad: 45
    }
    
    # PASO 3: Ejecutar HTTP PUT
    Cuando method PUT
    
    # PASO 4: Validar código HTTP (200 = OK)
    Entonces status 200
    
    # PASO 5: Validar que los cambios se aplicaron
    Y match response.nombre == 'Laptop Dell XPS 15'
    Y match response.precio == 1599.99
    Y match response.cantidad == 45
```

**Explicación:**
- `method PUT` → Actualiza el recurso completo (reemplazar)
- `method PATCH` → Actualiza parcialmente (solo campos enviados)
- La respuesta debe mostrar los nuevos valores

---

### Ejemplo 5: DELETE - Eliminar Producto

```gherkin
  Escenario: Eliminar un producto existente
    # PASO 1: Identificar producto a eliminar
    Y path 'products', productId
    
    # PASO 2: DELETE no necesita request body
    Cuando method DELETE
    
    # PASO 3: Validar código HTTP (204 = No Content)
    Entonces status 204
    
    # PASO 4: Verificar que realmente fue eliminado
    Y path 'products', productId
    Y method GET
    Entonces status 404
    Y print 'Producto eliminado correctamente'
```

**Explicación:**
- `status 204` → Eliminación exitosa (sin contenido en respuesta)
- Verificamos haciendo GET al mismo ID
- Debe retornar 404 (no existe)

---

### Ejemplo 6: Validación de Datos Inválidos

```gherkin
  Escenario: Intentar crear producto sin nombre
    Y path 'products'
    
    # PASO 1: Intentar crear sin el campo 'nombre'
    Y request {
      descripcion: 'Sin nombre',
      precio: 100.00,
      cantidad: 10
    }
    
    Cuando method POST
    
    # PASO 2: Esperar error (400 = Bad Request)
    Entonces status 400
    
    # PASO 3: Validar mensaje de error específico
    Y match response.error contains 'nombre'
    Y print 'Validación funcionó correctamente'
```

**Validaciones comunes:**
- `status 400` → Datos inválidos
- `contains 'nombre'` → El error menciona qué campo falta/es inválido

---

### Ejemplo 7: Variables y Reutilización de Datos

```gherkin
  Escenario: Usar variables en múltiples pasos
    # PASO 1: Crear timestamp único para SKU
    Y def timestamp = java.lang.System.currentTimeMillis()
    
    # PASO 2: Crear producto con SKU único
    Y path 'products'
    Y request {
      nombre: 'iPhone 15',
      precio: 999.99,
      cantidad: 30,
      sku: 'IPHONE-15-' + timestamp  # Usar timestamp
    }
    Y method POST
    Y status 201
    
    # PASO 3: Guardar valores de respuesta
    Y def productId = response.id
    Y def productName = response.nombre
    Y def skuCreado = response.sku
    
    # PASO 4: Usar valores guardados en siguiente GET
    Y path 'products', productId
    Y method GET
    Y status 200
    
    # PASO 5: Validar con variables
    Y match response.nombre == productName
    Y match response.sku == skuCreado
```

**Variables útiles:**
- `java.lang.System.currentTimeMillis()` → Timestamp único
- `response.id` → Guardar ID de respuesta
- `response.error` → Capturar mensaje de error

---

### Ejemplo 8: Ciclo CRUD Completo en Un Escenario

```gherkin
  Escenario: Ciclo completo CRUD
    # CREATE
    Y path 'products'
    Y request { nombre: 'Monitor', precio: 350.00, cantidad: 15, sku: 'MON-001' }
    Y method POST
    Y status 201
    Y def id = response.id
    Y print '✓ CREATE:', id
    
    # READ
    Y path 'products', id
    Y method GET
    Y status 200
    Y print '✓ READ ok'
    
    # UPDATE
    Y path 'products', id
    Y request { nombre: 'Monitor 4K', precio: 450.00 }
    Y method PUT
    Y status 200
    Y print '✓ UPDATE ok'
    
    # DELETE
    Y path 'products', id
    Y method DELETE
    Y status 204
    Y print '✓ DELETE ok'
    
    # VERIFY deleted
    Y path 'products', id
    Y method GET
    Y status 404
    Y print '✓ VERIFY deleted'
```

---

## Patrón de Validaciones

### Validaciones de Tipo

```gherkin
Y match response.id == '#number'           # Es número
Y match response.nombre == '#string'       # Es texto
Y match response.items == '#array'         # Es arreglo
Y match response.activo == '#boolean'      # Es booleano
```

### Validaciones de Contenido

```gherkin
Y match response.nombre == 'Laptop'        # Exacto
Y match response.error contains 'precio'   # Contiene
Y match response.id > 0                    # Mayor que
Y match response.precio < 2000             # Menor que
Y match response.descuento >= 0            # Mayor o igual
Y match response.cantidad <= 100           # Menor o igual
```

### Validaciones de Arrays

```gherkin
Y match response.items == '#array'
Y match response.items[0].nombre == 'Laptop'
Y match each response.items[*].precio > 0  # Todos > 0
```

---

## Headers Comunes

```gherkin
Antecedentes:
  Dado url 'http://localhost:8080/api/v1'
  Y header Content-Type = 'application/json'      # JSON
  Y header Accept = 'application/json'            # Acepta JSON
  Y header Authorization = 'Bearer TOKEN'         # Si requiere auth
```

---

## Parámetros de Query

```gherkin
Y path 'products'
Y param limit = 10        # &limit=10
Y param offset = 0        # &offset=0
Y param categoria = 'Electrónica'  # &categoria=Electrónica
Y method GET
```

Genera: `GET /api/v1/products?limit=10&offset=0&categoria=Electrónica`

---

## Expresiones JavaScript

```gherkin
# Definir variable
Y def total = 0

# Incrementar
Y eval total++  o  Y eval total = total + 1

# Condicional
Y eval if (response.id > 0) { karate.log('ID válido') }

# Loop
Y eval for (var i = 0; i < 3; i++) { karate.log(i) }

# Print
Y print 'Mensaje:', response.nombre
```

---

## Flujo Típico de una Prueba

```
┌─────────────────────────────────────────────┐
│ 1. Definir URL Base                         │
│    Dado url 'http://localhost:8080/api/v1' │
└─────────────────────────────────────────────┘
                    ↓
┌─────────────────────────────────────────────┐
│ 2. Establecer Headers                       │
│    Y header Content-Type = 'application/json'│
└─────────────────────────────────────────────┘
                    ↓
┌─────────────────────────────────────────────┐
│ 3. Definir Endpoint                         │
│    Y path 'products'                         │
└─────────────────────────────────────────────┘
                    ↓
┌─────────────────────────────────────────────┐
│ 4. Crear Payload (si aplica)                │
│    Y request { nombre: 'Laptop' }           │
└─────────────────────────────────────────────┘
                    ↓
┌─────────────────────────────────────────────┐
│ 5. Ejecutar Solicitud                       │
│    Cuando method POST                        │
└─────────────────────────────────────────────┘
                    ↓
┌─────────────────────────────────────────────┐
│ 6. Validar Código HTTP                      │
│    Entonces status 201                       │
└─────────────────────────────────────────────┘
                    ↓
┌─────────────────────────────────────────────┐
│ 7. Validar Contenido                        │
│    Y match response.id > 0                   │
└─────────────────────────────────────────────┘
                    ↓
┌─────────────────────────────────────────────┐
│ 8. Guardar Valores (si necesita)            │
│    Y def productId = response.id             │
└─────────────────────────────────────────────┘
```

---

## Próximos Pasos

1. ✅ Lee los archivos `.feature` en `src/test/resources/features/`
2. ✅ Ejecuta las pruebas: `mvn test`
3. ✅ Revisa los reportes en `target/surefire-reports/`
4. ✅ Modifica según necesidades de tu API

---

**Última actualización:** 17 de Marzo, 2026
