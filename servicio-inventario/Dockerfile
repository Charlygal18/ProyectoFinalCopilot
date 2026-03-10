# Etapa 1: Construcción (Build Stage)
FROM maven:3.9-eclipse-temurin-17-alpine AS builder

LABEL maintainer="Proyecto Spring Boot"
LABEL description="Constructor del servicio-inventario"

# Establecer directorio de trabajo
WORKDIR /build

# Copiar archivos de configuración de Maven
COPY pom.xml .
COPY .mvn .mvn

# Descargar dependencias (caché layer)
RUN mvn dependency:go-offline -B

# Copiar código fuente
COPY src src

# Compilar y empaquetar la aplicación
RUN mvn clean package -DskipTests -q

# Etapa 2: Runtime (Ejecución Ligera)
FROM eclipse-temurin:17-jre-alpine

LABEL maintainer="Proyecto Spring Boot"
LABEL description="Contenedor de ejecución del servicio-inventario"

# Instalar curl para health checks
RUN apk add --no-cache curl

# Crear usuario no-root para seguridad
RUN addgroup -S appgroup && adduser -S appuser -G appgroup

# Establecer directorio de trabajo
WORKDIR /app

# Copiar JAR desde etapa de construcción
COPY --from=builder /build/target/servicio-inventario-1.0.0.jar app.jar

# Cambiar propietario del archivo
RUN chown appuser:appgroup /app/app.jar

# Cambiar a usuario no-root
USER appuser

# Exponer puerto
EXPOSE 8080

# Health Check
HEALTHCHECK --interval=30s --timeout=10s --start-period=40s --retries=3 \
    CMD curl -f http://localhost:8080/api/products || exit 1

# Ejecutar aplicación
ENTRYPOINT ["java", "-jar", "app.jar"]
