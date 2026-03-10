# servicio-inventario

Servicio de inventario Spring Boot con dependencias de Web, Data JPA, H2 y Lombok.

## Características

- **Spring Boot 3.1.5**
- **Spring Web**: Para crear APIs REST
- **Spring Data JPA**: Para acceso a datos con Hibernate
- **H2 Database**: Base de datos en memoria para desarrollo y pruebas
- **Lombok**: Para reducir código boilerplate
- **Java 17**: Versión de Java utilizada

## Estructura del Proyecto

```
servicio-inventario/
├── src/
│   ├── main/
│   │   ├── java/com/middleware/app/
│   │   │   ├── controller/       # Controladores REST
│   │   │   ├── entity/           # Entidades JPA
│   │   │   ├── repository/       # Repositorios de datos
│   │   │   ├── service/          # Servicios de lógica de negocio
│   │   │   └── ProyectoMiddlewareApplication.java  # Clase principal
│   │   └── resources/
│   │       └── application.yml   # Configuración de la aplicación
│   └── test/
│       └── java/com/middleware/app/
├── pom.xml                       # Configuración de Maven
└── README.md
```

## Dependencias Incluidas

### Web
- `spring-boot-starter-web`: Soporte para aplicaciones web y REST

### Data JPA
- `spring-boot-starter-data-jpa`: Acceso a datos con JPA/Hibernate

### Base de Datos
- `h2`: Base de datos relacional en memoria

### Utilidades
- `lombok`: Anotaciones para reducir código
- `spring-boot-devtools`: Herramientas de desarrollo
- `spring-boot-starter-test`: Framework para pruebas

## Configuración

### Base de Datos H2

La aplicación usa H2 como base de datos en memoria. Puedes acceder a la consola H2 en:

```
http://localhost:8080/api/h2-console
```

**Credenciales:**
- URL: `jdbc:h2:mem:testdb`
- Usuario: `sa`
- Contraseña: (vacía)

### Propiedades Principales

Las propiedades se encuentran en `src/main/resources/application.yml`:

- `server.port`: Puerto del servidor (8080)
- `server.servlet.context-path`: Ruta raíz de la API (/api)
- `spring.jpa.hibernate.ddl-auto`: Estrategia de DDL (update)

## Cómo Ejecutar

### Requisitos
- Java 17 o superior
- Maven 3.6.0 o superior

### Ejecución

```bash
# Compilar el proyecto
mvn clean install

# Ejecutar la aplicación
mvn spring-boot:run
```

La aplicación estará disponible en: `http://localhost:8080/api`

## Endpoints Ejemplo (User API)

### Crear usuario
```
POST /api/users
Content-Type: application/json

{
  "name": "Juan Pérez",
  "email": "juan@example.com",
  "phone": "123456789",
  "description": "Descripción del usuario"
}
```

### Obtener todos los usuarios
```
GET /api/users
```

### Obtener usuario por ID
```
GET /api/users/{id}
```

### Obtener usuario por email
```
GET /api/users/email/{email}
```

### Obtener usuarios activos
```
GET /api/users/active/list
```

### Actualizar usuario
```
PUT /api/users/{id}
Content-Type: application/json

{
  "name": "Nuevo Nombre",
  "email": "nuevo@example.com",
  "phone": "987654321",
  "description": "Nueva descripción",
  "isActive": true
}
```

### Eliminar usuario
```
DELETE /api/users/{id}
```

## Próximos Pasos

- Agregar validaciones en las entidades
- Implementar manejo global de excepciones
- Agregar autenticación y autorización
- Crear más entidades y repositorios según necesidades
- Escribir tests unitarios e integración
- Documentación con Swagger/OpenAPI

## Autor

servicio-inventario - 2024
