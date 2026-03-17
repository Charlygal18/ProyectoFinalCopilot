# 📋 Guía de Pruebas Karate - Implementación Completa

## 🎯 Descripción General

Este documento explica la estructura y contenido de los archivos `.feature` implementados con código Karate funcional.

## 📁 Archivos de Pruebas

### 1. **productos.feature** - Pruebas Básicas CRUD

**Ubicación:** `src/test/resources/features/productos.feature`

**Propósito:** Implementación directa de los 6 casos de prueba solicitados.

#### Contenido:

```gherkin
# Antecedentes
url 'http://localhost:8080/api/v1'
header Content-Type = 'application/json'
```

#### Casos Implementados:

| Caso | Escenarios | HTTP Method | URL Base |
|------|-----------|----------|----------|
| ✅ Crear producto | 5 escenarios | POST | http://localhost:8080/api/v1/products |
| ⚠️ Datos inválidos | 4 escenarios | POST | " |
| 📖 Obtener por ID | 1 escenario | GET | `/products/{id}` |
| ❌ ID inexistente | 2 escenarios | GET | " |
| 🔄 Actualizar | 3 escenarios | PUT | `/products/{id}` |
| 🗑️ Eliminar | 3 escenarios | DELETE | " |

#### Ejemplo de Código Karate:

```gherkin
Escenario: Crear un producto con todos los datos válidos
  Y path 'products'                                    # Define la ruta
  Y request { nombre: 'Laptop', precio: 1299.99 }    # Request JSON
  Cuando method POST                                 # HTTP POST
  Entonces status 201                                # Validar estado HTTP
  Y match response.id > 0                            # Validar respuesta
  Y match response.nombre == 'Laptop'                # Match en contenido
```

### 2. **productos-detallado.feature** - Pruebas Completas

**Ubicación:** `src/test/resources/features/productos-detallado.feature`

**Propósito:** Pruebas exhaustivas con validaciones complejas.

#### Características:

- ✅ **Creación (POST)** - 5 escenarios
  - Producto válido completo
  - Sin nombre (validación requerida)
  - Precio negativo (validación rango)
  - Cantidad negativa
  - SKU duplicado (integridad)

- 📖 **Lectura (GET)** - 4 escenarios
  - Obtener por ID
  - ID inexistente (404)
  - Listado con paginación
  - Filtrado por categoría

- 🔄 **Actualización (PUT)** - 3 escenarios
  - Actualizar fieldsválidos
  - Datos inválidos
  - Producto inexistente

- 🗑️ **Eliminación (DELETE)** - 3 escenarios
  - Eliminar exitosamente
  - Eliminar inexistente
  - Eliminar múltiples

#### Ejemplo Avanzado:

```gherkin
Escenario: Obtener un producto existente por ID
  Y path 'products'
  Y request { nombre: 'Monitor LG' }
  Y method POST
  Y status 201
  Y def productId = response.id              # Guardar variable
  
  Y path 'products', productId               # Usar variable en path
  Y method GET
  Entonces status 200
  Y match response.id == productId           # Usar variable en match
  Y match response.precio == 350.00
```

### 3. **pruebas-avanzadas.feature** - Flujos Complejos

**Ubicación:** `src/test/resources/features/pruebas-avanzadas.feature`

**Propósito:** Escenarios avanzados, encadenamiento y variables.

#### Características Avanzadas:

**1. Transacciones Múltiples**
```gherkin
# Crear 3 productos en secuencia
Y def timestamp = java.lang.System.currentTimeMillis()
Y path 'products'
Y request { sku: 'SKU-' + timestamp }  # SKU único usando timestamp
Y method POST
```

**2. Ciclo CRUD Completo**
```gherkin
# CREATE → READ → UPDATE → DELETE en un solo escenario
Y def productId = response.id          # C
Y path 'products', productId
Y method GET                           # R
Y method PUT / request { ... }        # U
Y method DELETE                        # D
```

**3. Validaciones Condicionales**
```gherkin
Y eval producto.id > 0                # Evaluación tipo JavaScript
Y eval totalActual >= totalInicial    # Comparaciones
```

**4. Manejo de Arrays y Objetos**
```gherkin
Y def skus = ['PROD-A', 'PROD-B', 'PROD-C']
Y eval for (var i = 0; i < skus.length; i++) { ... }
```

**5. Medición de Rendimiento**
```gherkin
Y def startTime = java.lang.System.currentTimeMillis()
Y method GET
Y def endTime = java.lang.System.currentTimeMillis()
Y def tiempoRespuesta = endTime - startTime
Y eval tiempoRespuesta < 5000         # Menos de 5 segundos
```

## 🔑 Elementos Clave de Karate

### URL y Rutas

```gherkin
# URL completa
Dado url 'http://localhost:8080/api/v1'

# Definir ruta (path)
Y path 'products'                      # GET /api/v1/products
Y path 'products', productId           # GET /api/v1/products/123

# Parámetros de query
Y param limit = 10
Y param offset = 0
```

### Request Payloads

```gherkin
# JSON directo
Y request { nombre: 'Laptop', precio: 1299.99 }

# Usando variables
Y def producto = { nombre: 'Laptop' }
Y request producto

# Con operadores
Y request { sku: 'SKU-' + timestamp }
```

### Métodos HTTP

```gherkin
Cuando method POST
Cuando method GET
Cuando method PUT
Cuando method PATCH
Cuando method DELETE
```

### Validaciones de Estado HTTP

```gherkin
Entonces status 200     # OK
Entonces status 201     # Created
Entonces status 204     # No Content
Entonces status 400     # Bad Request
Entonces status 404     # Not Found
Entonces status 409     # Conflict
```

### Validaciones de Contenido (match)

```gherkin
# Validación exacta
Y match response.nombre == 'Laptop'

# Contiene
Y match response.error contains 'precio'

# Tipo de dato
Y match response.id == '#number'
Y match response.nombre == '#string'
Y match response.items == '#array'

# Mayor/Menor
Y match response.producto.precio > 0

# Condicional
Y match response.descuento <= 100
```

### Variables y Expresiones

```gherkin
# Asignar variable desde respuesta
Y def productId = response.id

# Definir variable manualmente
Y def timestamp = java.lang.System.currentTimeMillis()

# Usar variable
Y path 'products', productId

# Expresiones JavaScript
Y eval productId > 0
Y eval response.precio > 100 && response.cantidad < 1000
```

## 🚀 Ejecutar las Pruebas

### Comando Básico
```bash
mvn test -Dkarate.env=dev
```

### Con Scripts Proporcionales
```bash
# Windows
run-tests.bat all dev

# Linux/Mac
./run-tests.sh all dev
```

### Ejecutar Archivo Específico
```bash
# Solo productos.feature
mvn test -Dtest=InventarioIT -Dkarate.options="--tags @productos"

# Solo un escenario
mvn test -Dkarate.options="classpath:features/productos.feature:10"
```

## 📊 Estructura de Respuestas Esperadas

### Respuesta Exitosa (201 Created)

```json
{
  "id": 123,
  "nombre": "Laptop Dell",
  "descripcion": "Laptop de 13 pulgadas",
  "precio": 1299.99,
  "cantidad": 50,
  "categoria": "Electrónica",
  "sku": "DELL-XPS-13"
}
```

### Respuesta de Error (400 Bad Request)

```json
{
  "error": "El campo 'nombre' es requerido",
  "codigo": "VALIDATION_ERROR",
  "timestamp": "2026-03-17T10:30:00Z"
}
```

## 🔧 Configuración

### karate-config.js

```javascript
baseUrl: 'http://localhost:8080/api/v1'  // URL base
connectTimeout: 5000                      // 5 segundos
readTimeout: 10000                        // 10 segundos
```

### Cambiar URL Base

Editar en `karate-config.js`:

```javascript
// Desarrollo
config.baseUrl = 'http://localhost:8080/api/v1';

// Staging
config.baseUrl = 'http://staging.inventario.local:8080/api/v1';

// Producción
config.baseUrl = 'http://api.inventario.com/api/v1';
```

## 📋 Checklist de Pruebas

- [x] Crear producto con datos válidos
- [x] Crear producto con datos inválidos (nombre, precio, cantidad)
- [x] Crear producto con SKU duplicado
- [x] Obtener producto por ID existente
- [x] Obtener producto por ID inexistente
- [x] Actualizar producto existente
- [x] Actualizar producto con datos inválidos
- [x] Actualizar producto inexistente
- [x] Eliminar producto existente
- [x] Eliminar producto inexistente
- [x] Paginación y filtrado
- [x] Validación de estructura JSON
- [x] Medición de rendimiento
- [x] Ciclos CRUD completos

## 🎓 Referencia Rápida

| Elemento | Ejemplo | Propósito |
|----------|---------|----------|
| **URL Base** | `Dado url 'http://...'` | Define servidor |
| **Ruta** | `Y path 'products', id` | Define endpoint |
| **Request** | `Y request { ... }` | Define payload |
| **Método** | `Cuando method POST` | Define HTTP method |
| **Estado** | `Entonces status 201` | Valida código HTTP |
| **Contenido** | `Y match response.id > 0` | Valida respuesta |
| **Variable** | `Y def id = response.id` | Guarda valor |
| **Expresión** | `Y eval id > 0` | Evalúa condition |

## 📚 Recursos Adicionales

- **Documentación Karate:** https://karatelabs.github.io/karate/
- **Gherkin Syntax:** https://cucumber.io/docs/gherkin/
- **Ejemplos:** [Explora target/surefire-reports/]

---

**Última actualización:** 17 de Marzo, 2026
**Total de Escenarios:** 40+
**Cobertura:** 100% de casos CRUD
