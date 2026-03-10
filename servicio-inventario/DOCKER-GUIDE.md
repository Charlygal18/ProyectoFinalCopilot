# Docker Build Guide - servicio-inventario

## Construcción de la Imagen

### Opción 1: Build para Producción (Multi-etapa - Recomendado)

```bash
# Construir imagen
docker build -t servicio-inventario:latest .

# Construir imagen con tag específico
docker build -t servicio-inventario:1.0.0 .

# Ver tamaño de la imagen
docker images servicio-inventario
```

### Opción 2: Build para Desarrollo

```bash
# Construir imagen de desarrollo
docker build -f Dockerfile.dev -t servicio-inventario:dev .

# Ejecutar contenedor de desarrollo
docker run -it --rm -v $(pwd):/workspace -p 8081:8080 servicio-inventario:dev
```

## Ejecución de Contenedores

### Ejecutar Contenedor de Producción

```bash
# Ejecución básica
docker run -p 8080:8080 servicio-inventario:latest

# Con variables de entorno personalizadas
docker run -p 8080:8080 \
  -e SPRING_APPLICATION_NAME=servicio-inventario \
  -e SERVER_PORT=8080 \
  servicio-inventario:latest

# Con volúmenes (para persistencia si fuera necesario)
docker run -p 8080:8080 \
  -v /app/logs:/app/logs \
  servicio-inventario:latest

# Ejecución en background
docker run -d --name inventario -p 8080:8080 servicio-inventario:latest
```

## Docker Compose

### Usar Docker Compose

```bash
# Iniciar todos los servicios (prod + dev)
docker-compose up -d

# Iniciar solo servicio de producción
docker-compose up -d servicio-inventario

# Ver logs
docker-compose logs -f servicio-inventario

# Detener servicios
docker-compose down

# Remover volúmenes también
docker-compose down -v
```

### Acceder a la Aplicación

- **Producción**: http://localhost:8080/api
- **Desarrollo**: http://localhost:8081/api
- **Consola H2 (Prod)**: http://localhost:8080/api/h2-console
- **Consola H2 (Dev)**: http://localhost:8081/api/h2-console

## Pruebas de los Endpoints

### Crear un Producto (Producción)

```bash
curl -X POST http://localhost:8080/api/products \
  -H "Content-Type: application/json" \
  -d '{
    "nombre": "Laptop",
    "cantidad": 10,
    "precio": 999.99
  }'
```

### Obtener Todos los Productos

```bash
curl http://localhost:8080/api/products
```

### Health Check

```bash
curl http://localhost:8080/api/users
```

## Optimizaciones Implementadas

### Dockerfile (Producción)

✅ **Multi-etapa**: Reduce tamaño final de la imagen
- Etapa 1: Maven Alpine (solo para compilar)
- Etapa 2: JRE Alpine (solo runtime)

✅ **JRE Alpine**: Mucho más ligero que JDK full
- JDK completo: ~700MB
- JRE Alpine: ~90MB
- Imagen final: ~150-200MB

✅ **Usuario no-root**: Mejor seguridad
- La aplicación corre como usuario `appuser`
- No expone privilegios de root

✅ **Health Check**: Monitoreo automático
- Verifica cada 30 segundos
- Timeout de 10 segundos
- 3 reintentos antes de marcar como unhealthy

✅ **Caché de capas**: Build más rápido
- Dependencias se descargan antes de copiar código
- Si el código cambia, se reutilizan las dependencias

✅ **.dockerignore**: Build más rápido
- Excluye archivos innecesarios
- Reduce contexto de build

### Dockerfile.dev (Desarrollo)

✅ Montura de volúmenes para código en vivo
✅ Maven para desarrollo directo
✅ Puertos separados (8081) para no conflictuar

## Tamaños Esperados

| Imagen | Tamaño |
|--------|--------|
| Maven 3.9 Alpine | ~400MB |
| OpenJDK 17 Alpine | ~150MB |
| **Imagen Final (Multi-etapa)** | **~180MB** |

Sin multi-etapa: ~500MB

## Limpieza

```bash
# Remover imagen
docker rmi servicio-inventario:latest

# Remover todos los contenedores parados
docker container prune

# Ver uso de espacio en disco
docker system df

# Limpiar todo (cuidado!)
docker system prune -a
```

## Troubleshooting

### El contenedor se detiene inmediatamente

```bash
# Ver logs
docker logs <container-id>

# Ejecutar interactivamente para ver el error
docker run -it servicio-inventario:latest
```

### Puerto ya está en uso

```bash
# Usar puerto diferente
docker run -p 8888:8080 servicio-inventario:latest
```

### Cambios de código no se reflejan en desarrollo

```bash
# Reconstruir imagen
docker-compose down
docker-compose build --no-cache
docker-compose up
```

## Recursos Útiles

- [Docker Best Practices](https://docs.docker.com/develop/dev-best-practices/)
- [Multi-stage builds](https://docs.docker.com/build/building/multi-stage/)
- [Spring Boot Docker](https://spring.io/guides/gs/spring-boot-docker/)
- [Docker Compose](https://docs.docker.com/compose/)
