#!/bin/bash

# Script para ejecutar pruebas de Karate y generar reporte HTML
# Proyecto: pruebas-inventario
# Descripción: Ejecuta todas las pruebas del framework Karate usando Maven

set -e  # Salir si hay algún error

# Colores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Encabezado
echo -e "${BLUE}"
echo "╔════════════════════════════════════════════════════════════╗"
echo "║      EJECUCIÓN DE PRUEBAS KARATE - pruebas-inventario     ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo -e "${NC}"

# Obtener directorio actual del script
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo -e "${YELLOW}📍 Directorio del proyecto: ${SCRIPT_DIR}${NC}"
cd "$SCRIPT_DIR"

# Verificar que Maven está instalado
if ! command -v mvn &> /dev/null; then
    echo -e "${RED}❌ Error: Maven no está instalado o no está en el PATH${NC}"
    echo "Por favor, instala Maven desde: https://maven.apache.org/download.cgi"
    exit 1
fi

# Verificar que Java está instalado
if ! command -v java &> /dev/null; then
    echo -e "${RED}❌ Error: Java no está instalado o no está en el PATH${NC}"
    echo "Por favor, instala Java desde: https://www.oracle.com/java/technologies/downloads/"
    exit 1
fi

echo -e "${YELLOW}📦 Versión de Maven:${NC}"
mvn --version | head -2

echo ""
echo -e "${YELLOW}☕ Versión de Java:${NC}"
java -version

echo ""
echo -e "${YELLOW}🧹 Limpiando artefactos previos...${NC}"
mvn clean > /dev/null 2>&1

echo -e "${YELLOW}▶️  Ejecutando pruebas de Karate...${NC}"
echo ""

# Ejecutar las pruebas
if mvn test; then
    echo ""
    echo -e "${GREEN}✅ Pruebas ejecutadas exitosamente${NC}"
    TEST_STATUS=0
else
    echo ""
    echo -e "${RED}❌ Algunas pruebas fallaron${NC}"
    TEST_STATUS=1
fi

# Verificar y mostrar reportes
echo ""
echo -e "${YELLOW}📊 Buscando reportes HTML...${NC}"

TARGET_DIR="$SCRIPT_DIR/target"
KARATE_RESULTS="$TARGET_DIR/karate-reports"
SUREFIRE_REPORTS="$TARGET_DIR/surefire-reports"

if [ -d "$KARATE_RESULTS" ]; then
    echo -e "${GREEN}✓ Reportes de Karate encontrados en:${NC}"
    echo "  $KARATE_RESULTS"
    
    # Buscar archivos HTML
    HTML_FILES=$(find "$KARATE_RESULTS" -name "*.html" 2>/dev/null | wc -l)
    if [ "$HTML_FILES" -gt 0 ]; then
        echo -e "  ${GREEN}📄 Archivos HTML: $HTML_FILES${NC}"
        
        # Mostrar ruta completa del reporte principal
        if [ -f "$KARATE_RESULTS/karate-summary.html" ]; then
            echo -e "  ${BLUE}→ Reporte principal: $KARATE_RESULTS/karate-summary.html${NC}"
        fi
    fi
else
    echo -e "${YELLOW}⊘ No se encontraron reportes de Karate${NC}"
fi

if [ -d "$SUREFIRE_REPORTS" ]; then
    echo -e "${GREEN}✓ Reportes de Surefire encontrados en:${NC}"
    echo "  $SUREFIRE_REPORTS"
fi

# Mostrar resumen de archivos en target
echo ""
echo -e "${YELLOW}📁 Contenido de target/:${NC}"
if [ -d "$TARGET_DIR" ]; then
    du -sh "$TARGET_DIR" 2>/dev/null || echo "  (Directorio vacío)"
    echo -e "  ${BLUE}Subdirectorios principales:${NC}"
    ls -d "$TARGET_DIR"/*/ 2>/dev/null | sed 's/^/    ➜ /' || echo "    (ninguno)"
fi

# Mostrar comandos útiles
echo ""
echo -e "${BLUE}╭─────────────────────────────────────────────────────────╮"
echo "│                    COMANDOS ÚTILES                        │"
echo "├─────────────────────────────────────────────────────────┤"
echo -e "│ Ejecutar solo un archivo .feature:                    │"
echo -e "│ ${GREEN}mvn test -Dkarate.options=\"src/test/resources/features/productos.feature\"${NC} │"
echo -e "│                                                         │"
echo -e "│ Ejecutar un escenario específico:                      │"
echo -e "│ ${GREEN}mvn test -Dkarate.options=\"src/test/resources/features/productos.feature:Escenario\"${NC} │"
echo "│                                                         │"
echo -e "│ Ejecutar con nivel de debug:                          │"
echo -e "│ ${GREEN}mvn test -Dkarate.options=\"-d\"${NC}                              │"
echo -e "╰─────────────────────────────────────────────────────────╯${NC}"

# Mostrar resumen final
echo ""
echo -e "${BLUE}╭─────────────────────────────────────────────────────────╮"
echo -e "│$(printf '%*s' $(((57+${#SCRIPT_DIR})/2)) )RESUMEN DE EJECUCIÓN${NC}$(printf '%*s' $(((57-${#SCRIPT_DIR})/2)) )│"
echo "├─────────────────────────────────────────────────────────┤"
echo -e "│ Fecha/Hora: $(date '+%Y-%m-%d %H:%M:%S')                          │"
echo -e "│ Directorio: ${SCRIPT_DIR}   │"
if [ $TEST_STATUS -eq 0 ]; then
    echo -e "│ ${GREEN}Estado: ✅ EXITOSO${NC}                              │"
else
    echo -e "│ ${RED}Estado: ❌ CON ERRORES${NC}                          │"
fi
echo -e "│ Reportes: target/karate-reports                      │"
echo -e "╰─────────────────────────────────────────────────────────╯${NC}"

# Salir con el código de estado adecuado
exit $TEST_STATUS
