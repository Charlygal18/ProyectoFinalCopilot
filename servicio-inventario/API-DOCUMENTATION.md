# API Endpoints - Servicio Inventario

## 🌐 URL Base
```
http://localhost:8080/api
```

## 📦 PRODUCTOS (Product API)

### 1. Crear Producto
**Método:** `POST`  
**Ruta:** `/products`  
**Contenido-Tipo:** `application/json`

**Body (JSON):**
```json
{
  "nombre": "Laptop Dell XPS 13",
  "cantidad": 50,
  "precio": 1299.99
}
```

**Respuesta Exitosa (201 Created):**
```json
{
  "id": 1,
  "nombre": "Laptop Dell XPS 13",
  "cantidad": 50,
  "precio": 1299.99
}
```

---

### 2. Obtener Todos los Productos
**Método:** `GET`  
**Ruta:** `/products`  
**Parámetros:** Ninguno

**Respuesta (200 OK):**
```json
[
  {
    "id": 1,
    "nombre": "Laptop Dell XPS 13",
    "cantidad": 50,
    "precio": 1299.99
  },
  {
    "id": 2,
    "nombre": "Mouse Logitech",
    "cantidad": 150,
    "precio": 29.99
  }
]
```

---

### 3. Obtener Producto por ID
**Método:** `GET`  
**Ruta:** `/products/{id}`  
**Ejemplo:** `/products/1`

**Respuesta (200 OK):**
```json
{
  "id": 1,
  "nombre": "Laptop Dell XPS 13",
  "cantidad": 50,
  "precio": 1299.99
}
```

**Respuesta si no existe (404 Not Found):** Empty body

---

### 4. Actualizar Producto
**Método:** `PUT`  
**Ruta:** `/products/{id}`  
**Ejemplo:** `/products/1`  
**Contenido-Tipo:** `application/json`

**Body (JSON):**
```json
{
  "nombre": "Laptop Dell XPS 15",
  "cantidad": 35,
  "precio": 1599.99
}
```

**Respuesta (200 OK):**
```json
{
  "id": 1,
  "nombre": "Laptop Dell XPS 15",
  "cantidad": 35,
  "precio": 1599.99
}
```

---

### 5. Eliminar Producto
**Método:** `DELETE`  
**Ruta:** `/products/{id}`  
**Ejemplo:** `/products/1`

**Respuesta (204 No Content):** Empty body

---

## 👥 USUARIOS (User API - Heredado del Proyecto Base)

### 1. Crear Usuario
**Método:** `POST`  
**Ruta:** `/users`  
**Contenido-Tipo:** `application/json`

**Body (JSON):**
```json
{
  "name": "Juan Pérez",
  "email": "juan.perez@example.com",
  "phone": "555-1234",
  "description": "Gerente de Inventario"
}
```

**Respuesta Exitosa (201 Created):**
```json
{
  "id": 1,
  "name": "Juan Pérez",
  "email": "juan.perez@example.com",
  "phone": "555-1234",
  "description": "Gerente de Inventario",
  "isActive": true
}
```

---

### 2. Obtener Todos los Usuarios
**Método:** `GET`  
**Ruta:** `/users`

**Respuesta (200 OK):**
```json
[
  {
    "id": 1,
    "name": "Juan Pérez",
    "email": "juan.perez@example.com",
    "phone": "555-1234",
    "description": "Gerente de Inventario",
    "isActive": true
  }
]
```

---

### 3. Obtener Usuario por ID
**Método:** `GET`  
**Ruta:** `/users/{id}`  
**Ejemplo:** `/users/1`

**Respuesta (200 OK):**
```json
{
  "id": 1,
  "name": "Juan Pérez",
  "email": "juan.perez@example.com",
  "phone": "555-1234",
  "description": "Gerente de Inventario",
  "isActive": true
}
```

---

### 4. Obtener Usuario por Email
**Método:** `GET`  
**Ruta:** `/users/email/{email}`  
**Ejemplo:** `/users/email/juan.perez@example.com`

**Respuesta (200 OK):**
```json
{
  "id": 1,
  "name": "Juan Pérez",
  "email": "juan.perez@example.com",
  "phone": "555-1234",
  "description": "Gerente de Inventario",
  "isActive": true
}
```

---

### 5. Obtener Usuarios Activos
**Método:** `GET`  
**Ruta:** `/users/active/list`

**Respuesta (200 OK):**
```json
[
  {
    "id": 1,
    "name": "Juan Pérez",
    "email": "juan.perez@example.com",
    "phone": "555-1234",
    "description": "Gerente de Inventario",
    "isActive": true
  }
]
```

---

### 6. Actualizar Usuario
**Método:** `PUT`  
**Ruta:** `/users/{id}`  
**Ejemplo:** `/users/1`  
**Contenido-Tipo:** `application/json`

**Body (JSON):**
```json
{
  "name": "Juan Carlos Pérez",
  "email": "juan.carlos@example.com",
  "phone": "555-5678",
  "description": "Gerente Senior de Inventario",
  "isActive": true
}
```

**Respuesta (200 OK):**
```json
{
  "id": 1,
  "name": "Juan Carlos Pérez",
  "email": "juan.carlos@example.com",
  "phone": "555-5678",
  "description": "Gerente Senior de Inventario",
  "isActive": true
}
```

---

### 7. Eliminar Usuario
**Método:** `DELETE`  
**Ruta:** `/users/{id}`  
**Ejemplo:** `/users/1`

**Respuesta (204 No Content):** Empty body

---

## 🗄️ Consola H2
**URL:** `http://localhost:8080/api/h2-console`

**Credenciales:**
- URL: `jdbc:h2:mem:testdb`
- Usuario: `sa`
- Contraseña: (vacía)

---

## 📊 Tabla de Resumen Rápido

| Recurso | Método | Ruta | Descripción |
|---------|--------|------|-------------|
| Productos | POST | `/products` | Crear producto |
| Productos | GET | `/products` | Obtener todos |
| Productos | GET | `/products/{id}` | Obtener por ID |
| Productos | PUT | `/products/{id}` | Actualizar |
| Productos | DELETE | `/products/{id}` | Eliminar |
| Usuarios | POST | `/users` | Crear usuario |
| Usuarios | GET | `/users` | Obtener todos |
| Usuarios | GET | `/users/{id}` | Obtener por ID |
| Usuarios | GET | `/users/email/{email}` | Obtener por email |
| Usuarios | GET | `/users/active/list` | Obtener activos |
| Usuarios | PUT | `/users/{id}` | Actualizar |
| Usuarios | DELETE | `/users/{id}` | Eliminar |

---

## 🚀 Instrucciones para Postman

### Opción 1: Usar la Colección JSON
1. Abre Postman
2. Haz clic en "Import"
3. Copia y pega el contenido de `Postman-Collection.json`
4. La colección se importará automáticamente

### Opción 2: Manual
1. Crea una nueva colección llamada "Servicio Inventario"
2. Crea las carpetas "Productos" y "Usuarios"
3. En cada carpeta, crea los requests según las rutas arriba
4. Configura los headers `Content-Type: application/json` para POST/PUT
5. Copia los bodies de los ejemplos

### Opción 3: Usar cURL
```bash
# Crear producto
curl -X POST http://localhost:8080/api/products \
  -H "Content-Type: application/json" \
  -d '{"nombre":"Laptop Dell XPS 13","cantidad":50,"precio":1299.99}'

# Obtener todos los productos
curl http://localhost:8080/api/products

# Obtener producto por ID
curl http://localhost:8080/api/products/1

# Actualizar producto
curl -X PUT http://localhost:8080/api/products/1 \
  -H "Content-Type: application/json" \
  -d '{"nombre":"Laptop Dell XPS 15","cantidad":35,"precio":1599.99}'

# Eliminar producto
curl -X DELETE http://localhost:8080/api/products/1
```

---

## ⚠️ Códigos de Respuesta

| Código | Significado |
|--------|------------|
| 200 | OK - Operación exitosa |
| 201 | Created - Recurso creado |
| 204 | No Content - Eliminado exitosamente |
| 400 | Bad Request - Datos inválidos |
| 404 | Not Found - Recurso no encontrado |
| 500 | Internal Server Error - Error del servidor |

---

## 🔧 Notas Importantes

- **H2 Database:** La base de datos está en memoria, por lo que los datos se perderán cuando reinicies la aplicación
- **IDs:** Se generan automáticamente con auto-increment
- **Validaciones:** El email de usuarios debe ser único
- **CORS:** Por defecto está habilitado para todos los orígenes
- **Timezone:** Asegúrate que tu servidor esté configurado correctamente

