# Guía de Ejecución de Pruebas Karate

Este proyecto incluye scripts para ejecutar automáticamente todas las pruebas de Karate y generar reportes HTML.

## 📋 Scripts Disponibles

### 1. **ejecutar_pruebas.sh** (Linux/Mac/WSL)
Script shell para sistemas Unix-like.

**Requisitos:**
- Bash shell
- Maven instalado
- Java instalado

**Uso:**
```bash
# Hacer el script ejecutable (primera vez)
chmod +x ejecutar_pruebas.sh

# Ejecutar
./ejecutar_pruebas.sh
```

**Características:**
- ✅ Limpieza automática de compilaciones previas
- ✅ Validación de Maven y Java
- ✅ Salida con colores para mejor legibilidad
- ✅ Detección automática de reportes
- ✅ Muestra comandos útiles
- ✅ Resumen detallado de ejecución

---

### 2. **ejecutar_pruebas.bat** (Windows)
Script batch para Windows CMD.

**Requisitos:**
- Windows 10+ (para soporte de colores ANSI)
- Maven instalado y en PATH
- Java instalado y en PATH

**Uso:**
```cmd
ejecutar_pruebas.bat
```

O simplemente hacer doble clic en el archivo.

**Características:**
- ✅ Limpieza automática de compilaciones previas
- ✅ Validación de Maven y Java
- ✅ Colores ANSI (requiere Windows 10+)
- ✅ Detección automática de reportes
- ✅ Muestra comandos útiles
- ✅ Resumen detallado de ejecución

---

## 🚀 Flujo de Ejecución

Ambos scripts siguen el mismo flujo:

1. **Validación**
   - Verifica que Maven esté instalado
   - Verifica que Java esté instalado
   - Muestra versiones

2. **Limpieza**
   - Ejecuta `mvn clean` para limpiar compilaciones previas

3. **Ejecución de Pruebas**
   - Ejecuta `mvn test`
   - Ejecuta todos los escenarios en `src/test/resources/features/`

4. **Generación de Reportes**
   - Maven genera reportes en `target/karate-reports/`
   - Se buscan y se muestran en la salida

5. **Resumen**
   - Muestra estado final (✅ Exitoso o ❌ Con Errores)
   - Lista la ubicación de los reportes

---

## 📊 Reportes Generados

Después de ejecutar los scripts, los reportes se encuentran en:

```
target/
├── karate-reports/
│   ├── karate-summary.html         ← Reporte consolidado
│   ├── features/
│   │   ├── productos.html
│   │   ├── productos-detallado.html
│   │   └── pruebas-avanzadas.html
│   └── ... (más archivos de reporte)
└── surefire-reports/
    ├── TEST-*.xml
    └── index.html
```

**Archivos principales:**
- `karate-summary.html` - Resumen general de todas las pruebas
- `productos.html` - Reporte del archivo productos.feature
- `productos-detallado.html` - Reporte del archivo productos-detallado.feature
- `pruebas-avanzadas.html` - Reporte del archivo pruebas-avanzadas.feature

---

## 🎯 Comandos Útiles Mostrados por los Scripts

### Ejecutar solo un archivo .feature
```bash
# Linux/Mac
mvn test -Dkarate.options="src/test/resources/features/productos.feature"

# Windows
mvn test -Dkarate.options="src/test/resources/features/productos.feature"
```

### Ejecutar un escenario específico
```bash
mvn test -Dkarate.options="src/test/resources/features/productos.feature:18"
```

### Ejecutar con nivel debug
```bash
mvn test -Dkarate.options="-d"
```

### Ver todas las opciones de Karate
```bash
mvn test -Dkarate.options="-h"
```

---

## 🔧 Configuración Avanzada

### En karate-config.js
```javascript
// Cambiar URL base según ambiente
var env = karate.getEnv(); // dev, test, prod
var baseUrl = {};
if (env == 'prod') {
  baseUrl = 'http://api.production.com';
} else {
  baseUrl = 'http://localhost:8080/api/v1';
}
```

### Ejecutar para un ambiente específico
```bash
mvn test -Dkarate.env=prod
```

---

## 🐛 Solución de Problemas

### Maven no se encuentra
```bash
# Linux/Mac
export PATH="/opt/maven/bin:$PATH"

# Windows - Agregar a Variables de Entorno
setx PATH "%PATH%;C:\apache-maven\bin"
```

### Java no se encuentra
```bash
# Linux/Mac
export JAVA_HOME="/usr/lib/jvm/java-11-openjdk"

# Windows - Agregar a Variables de Entorno
setx JAVA_HOME "C:\Program Files\Java\jdk-11"
```

### Colores ANSI no funcional en Windows
- Actualizar a Windows 10 Build 19041+
- O usar WSL (Windows Subsystem for Linux)
- O ejecutar desde Git Bash

### Las pruebas fallan pero no se ven errores
Ejecutar con debug:
```bash
mvn test -Dkarate.options="-d"
```

---

## 📈 Interpretación de Reportes

### Colores en reportes HTML
- 🟢 **Verde** - Prueba exitosa
- 🔴 **Rojo** - Prueba fallida
- 🟡 **Amarillo** - Prueba omitida o pendiente

### Métricas importantes
- **Total de Escenarios** - Cantidad total de pruebas
- **Exitosos** - Cuántas pasaron
- **Fallidos** - Cuántas no pasaron
- **Tasa de Éxito** - Porcentaje de pruebas que pasaron
- **Tiempo Total** - Duración total de ejecución

---

## 🔄 Integración con CI/CD

Para integrar con pipelines (GitHub Actions, Jenkins, GitLab CI, etc.):

### GitHub Actions
```yaml
- name: Ejecutar Pruebas Karate
  run: |
    cd pruebas-inventario
    bash ejecutar_pruebas.sh
```

### GitLab CI
```yaml
test:
  stage: test
  script:
    - cd pruebas-inventario
    - bash ejecutar_pruebas.sh
  artifacts:
    paths:
      - target/karate-reports/
```

### Jenkins
```groovy
stage('Test') {
  steps {
    dir('pruebas-inventario') {
      sh 'bash ejecutar_pruebas.sh'
    }
  }
}
```

---

## 📝 Notas Importantes

1. **Primera ejecución**: Puede tardar más tiempo debido a la descarga de dependencias
2. **API en vivo**: Asegúrate de que la API esté corriendo en `http://localhost:8080/api/v1`
3. **Permisos**: En Linux/Mac, asegúrate de que el script tenga permisos de ejecución
4. **Path absoluto**: Los scripts funcionan independientemente de dónde se ejecuten

---

## 🎓 Estructura de los Archivos .feature

```gherkin
# language: es
Funcionalidad: Descripción
  Antecedentes:
    Dado url 'http://localhost:8080/api/v1'
  
  Escenario: Caso de prueba
    Y path 'products'
    Y request { ... }
    Cuando method POST
    Entonces status 201
    Y match response == { ... }
```

---

## 📚 Recursos Adicionales

- [Documentación oficial de Karate](https://github.com/karatelabs/karate)
- [Referencia de sintaxis Gherkin](https://cucumber.io/docs/gherkin/)
- [Mi guía de validación de esquemas](./SCHEMA_VALIDATION_GUIDE.md)
- [Guía de inicio rápido del proyecto](./QUICKSTART.md)

---

¡Listo! Ahora puedes ejecutar todas tus pruebas Karate con un solo comando. 🚀
