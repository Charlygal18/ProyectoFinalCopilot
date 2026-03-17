#!/bin/bash
# Script de ayuda para ejecutar pruebas de Karate
# Uso: ./run-tests.sh [comando] [ambiente]

show_help() {
    echo ""
    echo "Uso: ./run-tests.sh [comando] [ambiente]"
    echo ""
    echo "Comandos disponibles:"
    echo "  all           - Ejecutar todas las pruebas (por defecto)"
    echo "  quick         - Ejecutar pruebas rápidas"
    echo "  it            - Ejecutar pruebas de integración"
    echo "  clean         - Limpiar artifacts antiguos"
    echo "  compile       - Compilar el proyecto"
    echo "  help          - Mostrar esta ayuda"
    echo ""
    echo "Ambientes disponibles:"
    echo "  dev           - Ambiente de desarrollo (por defecto)"
    echo "  staging       - Ambiente de staging"
    echo "  prod          - Ambiente de producción"
    echo ""
    echo "Ejemplos:"
    echo "  ./run-tests.sh all dev"
    echo "  ./run-tests.sh it staging"
    echo "  ./run-tests.sh quick prod"
    echo ""
}

if [ -z "$1" ]; then
    show_help
    exit 0
fi

COMANDO=$1
AMBIENTE=${2:-dev}

echo ""
echo "============================================"
echo "Pruebas de Inventario - Karate"
echo "============================================"
echo "Comando: $COMANDO"
echo "Ambiente: $AMBIENTE"
echo "============================================"
echo ""

case "$COMANDO" in
    all)
        echo "Ejecutando todas las pruebas..."
        mvn clean test -Dkarate.env=$AMBIENTE
        ;;
    quick)
        echo "Ejecutando pruebas rápidas..."
        mvn test -Dkarate.env=$AMBIENTE -q
        ;;
    it)
        echo "Ejecutando pruebas de integración..."
        mvn clean integration-test -Dkarate.env=$AMBIENTE
        ;;
    clean)
        echo "Limpiando artifacts..."
        mvn clean
        ;;
    compile)
        echo "Compilando proyecto..."
        mvn compile test-compile
        ;;
    help)
        show_help
        ;;
    *)
        echo "Error: comando no reconocido: $COMANDO"
        echo "Usa './run-tests.sh help' para más información"
        exit 1
        ;;
esac

echo ""
echo "============================================"
echo "Pruebas completadas"
echo "============================================"
echo ""
echo "Los reportes están disponibles en:"
echo "  - target/surefire-reports/"
echo "  - target/failsafe-reports/"
echo ""
