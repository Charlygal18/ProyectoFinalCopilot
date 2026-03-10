# 📦 Postman Collection Guide - Product CRUD API

## 🚀 Importar Colección en Postman

### Pasos:

1. **Abre Postman** (descárgalo si no lo tienes)
2. **Haz clic en "Import"** (arriba a la izquierda)
3. **Selecciona "Upload Files"**
4. **Elige el archivo**: `Postman-Product-Collection.json`
5. **Click en "Import"**
6. ✅ **¡Listo!** La colección se habrá importado

---

## 📋 APIs Disponibles

### 1️⃣ **CREATE - Crear Nuevo Producto**

**Método:** `POST`  
**URL:** `http://localhost:8080/api/products`

**Headers:**
```
Content-Type: application/json
```

**Body (JSON):**
```json
{
  "nombre": "Laptop Dell XPS 13",
  "cantidad": 50,
  "precio": 1299.99
}
```

**Respuesta (201 Created):**
```json
{
  "id": 1,
  "nombre": "Laptop Dell XPS 13",
  "cantidad": 50,
  "precio": 1299.99
}
```

---

### 2️⃣ **READ ALL - Obtener Todos los Productos**

**Método:** `GET`  
**URL:** `http://localhost:8080/api/products`

**Headers:** Ninguno requerido

**Body:** Vacío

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

### 3️⃣ **READ BY ID - Obtener Producto por ID**

**Método:** `GET`  
**URL:** `http://localhost:8080/api/products/{id}`  
**Ejemplo:** `http://localhost:8080/api/products/1`

**Headers:** Ninguno requerido

**Body:** Vacío

**Respuesta (200 OK):**
```json
{
  "id": 1,
  "nombre": "Laptop Dell XPS 13",
  "cantidad": 50,
  "precio": 1299.99
}
```

**Respuesta si no existe (404 Not Found):**
```
Empty body
```

---

### 4️⃣ **UPDATE - Actualizar Producto**

**Método:** `PUT`  
**URL:** `http://localhost:8080/api/products/{id}`  
**Ejemplo:** `http://localhost:8080/api/products/1`

**Headers:**
```
Content-Type: application/json
```

**Body (JSON):** *(Todos los campos son requeridos)*
```json
{
  "nombre": "Laptop Dell XPS 15 Actualizada",
  "cantidad": 35,
  "precio": 1599.99
}
```

**Respuesta (200 OK):**
```json
{
  "id": 1,
  "nombre": "Laptop Dell XPS 15 Actualizada",
  "cantidad": 35,
  "precio": 1599.99
}
```

---

### 5️⃣ **DELETE - Eliminar Producto**

**Método:** `DELETE`  
**URL:** `http://localhost:8080/api/products/{id}`  
**Ejemplo:** `http://localhost:8080/api/products/1`

**Headers:** Ninguno requerido

**Body:** Vacío

**Respuesta (204 No Content):**
```
Empty body
```

---

## 🧪 Casos de Prueba Recomendados

### Flujo Completo (Orden sugerido):

1. **Crear 3 productos** con POST
   ```json
   {
     "nombre": "Teclado Mecánico",
     "cantidad": 25,
     "precio": 89.99
   }
   ```

2. **Obtener todos** con GET (debería mostrar los 3)

3. **Obtener por ID** específica (por ejemplo ID=1)

4. **Actualizar** un producto (PUT con ID=1)

5. **Obtener todos nuevamente** para confirmar cambios

6. **Eliminar** un producto (DELETE con ID=1)

7. **Obtener todos** para confirmar que se eliminó

---

## 📊 Respuestas HTTP Esperadas

| Operación | Método | Respuesta Exitosa |
|-----------|--------|-------------------|
| Crear | POST | 201 Created |
| Obtener Todos | GET | 200 OK |
| Obtener por ID | GET | 200 OK (o 404 si no existe) |
| Actualizar | PUT | 200 OK (o 404 si no existe) |
| Eliminar | DELETE | 204 No Content |

---

## 🔍 Validaciones

El servicio valida:
- ✅ `nombre`: Requerido, máximo 150 caracteres
- ✅ `cantidad`: Requerido, número entero
- ✅ `precio`: Requerido, número decimal

---

## 💾 Consola H2 (Base de Datos)

Para ver directamente la base de datos:

**URL:** `http://localhost:8080/api/h2-console`

**Credenciales:**
- **JDBC URL**: `jdbc:h2:mem:testdb`
- **Usuario**: `sa`
- **Contraseña**: (dejar en blanco)

**Query útil:**
```sql
SELECT * FROM products;
```

---

## 🚨 Problemas Comunes

### "Could not send request"
➜ Verifica que el servidor esté en ejecución en `http://localhost:8080`

### "404 Not Found"
➜ El producto no existe, verifica el ID

### "400 Bad Request"
➜ Falta algún campo requerido en el body

### "500 Internal Server Error"
➜ Revisa los logs del servidor

---

## 💡 Tips

- Siempre debes tener el servidor running en `http://localhost:8080`
- Copia el JSON de ejemplo del documento y modifica según necesites
- Usa el color coding de Postman para ver rápidamente si la respuesta es exitosa
- Abre la pestaña "Tests" para automatizar validaciones
- Usa "Save Response" para guardar ejemplos

---

## 📝 Variables de Entorno (Avanzado)

En Postman puedes crear variables para reutilizar en todos los requests:

```javascript
// En la colección, ir a Pre-request Script:
pm.collectionVariables.set("base_url", "http://localhost:8080");
pm.collectionVariables.set("api_path", "/api/products");
```

Luego usar en las URLs:
```
{{base_url}}{{api_path}}
```

---

## 🎯 Quick Reference

```
POST   /api/products              ➜ Crear
GET    /api/products              ➜ Todos
GET    /api/products/1            ➜ Por ID
PUT    /api/products/1            ➜ Actualizar
DELETE /api/products/1            ➜ Eliminar
```

