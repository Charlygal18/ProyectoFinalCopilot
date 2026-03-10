# 🐳 Dockerfile Optimizado - Guía de Uso

## 📋 Características del Dockerfile

### Construcción Multi-etapas
```
Etapa 1: BUILD (Maven + JDK 17 Alpine)
  └─ Descarga dependencias y compila el código
  
Etapa 2: RUNTIME (JRE 17 Alpine - Solo runtime)
  └─ Copia el JAR compilado
  └─ Ejecuta la aplicación
```

### Optimizaciones Implementadas

✅ **Multi-etapa**: Reduce el tamaño de ~500MB a ~180MB
✅ **Alpine Linux**: Base ultra-ligera (solo lo necesario)
✅ **JRE en lugar de JDK**: No incluye herramientas innecesarias
✅ **Usuario no-root**: Corre como `appuser` (mayor seguridad)
✅ **Health Check**: Verifica la salud del contenedor cada 30s
✅ **Caché de capas**: Las dependencias se descargan primero para reutilizar caché

---

## 🏗️ Construcción de la Imagen

### Opción 1: Build Local

```bash
# Navegar al proyecto
cd c:\Users\carl3\Documents\JAVA-SPRING\GitHubCopilot\ProyectoFinalCopilot\servicio-inventario

# Construir imagen
docker build -t servicio-inventario:1.0.0 .

# Construir con tag latest también
docker build -t servicio-inventario:latest .
```

### Opción 2: Build y etiquetado múltiple

```bash
docker build -t servicio-inventario:1.0.0 -t servicio-inventario:latest .
```

### Ver el tamaño de la imagen

```bash
docker images servicio-inventario
```

**Tamaño esperado:** ~180-200 MB

---

## 🚀 Ejecutar el Contenedor

### Ejecución Básica

```bash
docker run -p 8080:8080 servicio-inventario:1.0.0
```

### Ejecución en Background (Detached)

```bash
docker run -d --name inventario -p 8080:8080 servicio-inventario:1.0.0
```

### Ver logs del contenedor

```bash
# Ver logs en tiempo real
docker logs -f inventario

# Ver últimas 50 líneas
docker logs --tail 50 inventario
```

### Detener el contenedor

```bash
docker stop inventario
```

### Eliminar el contenedor

```bash
docker rm inventario
```

---

## 🌐 Acceso a la Aplicación

Una vez que el contenedor esté en ejecución:

- **API Base URL**: `http://localhost:8080/api`
- **Todos los Productos**: `http://localhost:8080/api/products`
- **Consola H2**: `http://localhost:8080/api/h2-console`

---

## 📊 Health Check

El Dockerfile incluye un health check que verifica la disponibilidad del servicio:

```bash
# Ver estado del health check
docker ps

# Mostrarán:
# HEALTHY  - La aplicación está funcionando correctamente
# UNHEALTHY - Hay un problema con la aplicación
```

---

## 🔧 Variables de Entorno (Opcional)

Puedes pasar variables de entorno a Spring Boot:

```bash
docker run -d --name inventario \
  -p 8080:8080 \
  -e SPRING_APPLICATION_NAME=servicio-inventario \
  -e SERVER_PORT=8080 \
  servicio-inventario:1.0.0
```

---

## 📐 Comparación de Tamaños

| Escenario | Tamaño |
|-----------|--------|
| JDK 17 completo | ~700 MB |
| JRE 17 estándar | ~200 MB |
| **JRE 17 Alpine** | **~90 MB** |
| **Imagen final (multi-etapa)** | **~150-180 MB** |

---

## 🛑 Troubleshooting

### El contenedor se detiene inmediatamente

```bash
# Ver logs para identificar el error
docker logs inventario

# Ejecutar interactivamente para ver detalles
docker run -it servicio-inventario:1.0.0
```

### Puerto 8080 ya está en uso

```bash
# Usar puerto diferente
docker run -p 8888:8080 servicio-inventario:1.0.0

# O matar el proceso
lsof -i :8080
kill -9 <PID>
```

### El contenedor no responde al health check

```bash
# Verificar que la app está iniciando correctamente
docker logs inventario

# Esperar más tiempo para el start-period (40s)
# El health check tiene un período de gracia de 40 segundos
```

---

## 🧹 Limpiar

```bash
# Remover contenedor
docker rm inventario

# Remover imagen
docker rmi servicio-inventario:1.0.0

# Remover todas las imágenes y contenedores no usados
docker system prune -a
```

---

## 📋 Resumen de Capas del Dockerfile

1. **Capa Base (Builder)**: Maven + JDK 17 Alpine
2. **Capa de Dependencias**: Descarga de dependencias Maven
3. **Capa de Código**: Copia del código fuente
4. **Capa de Compilación**: Ejecución de mvn package
5. **Capa Base Final**: JRE 17 Alpine (nueva imagen)
6. **Capa de Runtime**: Copia del JAR compilado
7. **Capa de Usuario**: Creación del usuario no-root
8. **Capa Final**: ENTRYPOINT para ejecutar la app

---

## ✅ Checklist pre-Deploy

- [ ] Docker está instalado y ejecutándose
- [ ] El proyecto está compilado (`mvn package`)
- [ ] La imagen se construyó exitosamente
- [ ] El contenedor inicia sin errores
- [ ] Los endpoints responden correctamente
- [ ] El health check marca HEALTHY

