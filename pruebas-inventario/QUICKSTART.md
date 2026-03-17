# Guía de Inicio Rápido - Pruebas Karate de Inventario

## 5 Minutos para Empezar

### 1. Preparación Inicial

```bash
# Navega al proyecto
cd ProyectoFinalCopilot/pruebas-inventario

# Instala dependencias de Maven
mvn clean install
```

### 2. Asegúrate que la API está corriendo

La API de Inventario debe estar disponible en:
```
http://localhost:8080/api/v1
```

Si está en otro puerto, edita:
- `src/test/resources/karate-config.js` - Línea 11: `baseUrl`

### 3. Ejecuta los tests

**Windows:**
```bash
run-tests.bat all dev
```

**Linux/Mac:**
```bash
chmod +x run-tests.sh
./run-tests.sh all dev
```

**O directamente con Maven:**
```bash
mvn test -Dkarate.env=dev
```

### 4. Visualiza los Reportes

Los resultados aparecerán en la consola y se guardarán en:
```
target/surefire-reports/
```

## Estructura de Archivos Principales

| Archivo | Propósito |
|---------|-----------|
| `pom.xml` | Configuración Maven y dependencias |
| `src/test/java/com/inventario/karate/InventarioIT.java` | Test Runner |
| `src/test/resources/karate-config.js` | Configuración global |
| `src/test/resources/features/productos.feature` | Tests básicos |
| `src/test/resources/features/productos-detallado.feature` | Tests completos |
| `src/test/resources/helpers.js` | Funciones auxiliares |

## Comandos Comunes

```bash
# Ejecutar todas las pruebas
mvn test

# Ejecutar en un ambiente específico
mvn test -Dkarate.env=staging

# Ejecutar una prueba específica
mvn test -Dtest=InventarioIT

# Ver logs en tiempo real
mvn test -X

# Limpiar y ejecutar
mvn clean test -Dkarate.env=dev

# Generar reportes detallados
mvn clean test failsafe:integration-test
```

## Ejemplos de Uso

### Acceder a variables de configuración

En los archivos `.feature`:
```gherkin
Dado url baseUrl + '/products'
```

### Validar respuestas JSON

```gherkin
Entonces match response.id == '#number'
Entonces match response.nombre == '#string'
Entonces match response.precio > 0
```

### Reutilizar datos entre pasos

```gherkin
Cuando method POST
Entonces status 201
Y def productId = response.id

Dado path '/products/' + productId
Cuando method GET
Entonces status 200
```

## Solución de Problemas

### "Connection refused"
- Verifica que la API está running
- Comprueba la URL en `karate-config.js`
- Prueba: `curl http://localhost:8080/api/v1/products`

### "No tests found"
- Asegúrate que los `.feature` están en `src/test/resources/features/`
- El Test Runner debe estar en `src/test/java/` y terminar en `IT.java`

### Tests fallan aleatoriamente
- El servidor puede estar lento
- Aumenta los timeouts en `karate-config.js`
- Incrementa esperas con `* delay(ms)`

### Reportes no se generan
```bash
mvn clean
mvn test
```

## Pasos Siguientes

1. **Agregar más tests**: Crea nuevo archivo en `src/test/resources/features/`
2. **Personalizar configuración**: Edita `karate-config.js`
3. **Crear helpers**: Agrega funciones en `helpers.js`
4. **Integrar en CI/CD**: Usa los comandos Maven en tu pipeline

## Recursos Útiles

- [Karate Documentation](https://karatelabs.github.io/karate/)
- [Gherkin Syntax](https://cucumber.io/docs/gherkin/)
- [GitHub Karate Examples](https://github.com/karatelabs/karate/tree/master/karate-demo)

---

¡Listo! Ya puedes ejecutar pruebas de API automatizadas con Karate.
