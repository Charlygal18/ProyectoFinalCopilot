@echo off
REM Script de ayuda para ejecutar pruebas de Karate
REM Uso: run-tests.bat [comando] [ambiente]

setlocal enabledelayedexpansion

if "%1"=="" (
    echo.
    echo Uso: run-tests.bat [comando] [ambiente]
    echo.
    echo Comandos disponibles:
    echo   all           - Ejecutar todas las pruebas (por defecto)
    echo   quick         - Ejecutar pruebas rápidas
    echo   it            - Ejecutar pruebas de integración
    echo   clean         - Limpiar artifacts antiguos
    echo   compile       - Compilar el proyecto
    echo   help          - Mostrar esta ayuda
    echo.
    echo Ambientes disponibles:
    echo   dev           - Ambiente de desarrollo (por defecto)
    echo   staging       - Ambiente de staging
    echo   prod          - Ambiente de producción
    echo.
    echo Ejemplos:
    echo   run-tests.bat all dev
    echo   run-tests.bat it staging
    echo   run-tests.bat quick prod
    echo.
    goto :eof
)

set COMANDO=%1
set AMBIENTE=%2

if "%AMBIENTE%"=="" set AMBIENTE=dev

echo.
echo ============================================
echo Pruebas de Inventario - Karate
echo ============================================
echo Comando: %COMANDO%
echo Ambiente: %AMBIENTE%
echo ============================================
echo.

if /I "%COMANDO%"=="all" (
    echo Ejecutando todas las pruebas...
    call mvn clean test -Dkarate.env=%AMBIENTE%
) else if /I "%COMANDO%"=="quick" (
    echo Ejecutando pruebas rápidas...
    call mvn test -Dkarate.env=%AMBIENTE% -q
) else if /I "%COMANDO%"=="it" (
    echo Ejecutando pruebas de integración...
    call mvn clean integration-test -Dkarate.env=%AMBIENTE%
) else if /I "%COMANDO%"=="clean" (
    echo Limpiando artifacts...
    call mvn clean
) else if /I "%COMANDO%"=="compile" (
    echo Compilando proyecto...
    call mvn compile test-compile
) else if /I "%COMANDO%"=="help" (
    call :mostrar_ayuda
) else (
    echo Error: comando no reconocido: %COMANDO%
    echo Usa "run-tests.bat help" para más información
    exit /b 1
)

echo.
echo ============================================
echo Pruebas completadas
echo ============================================
echo.
echo Los reportes están disponibles en:
echo   - target/surefire-reports/
echo   - target/failsafe-reports/
echo.

goto :eof

:mostrar_ayuda
echo.
echo Ayuda - Pruebas de Karate para API de Inventario
echo.
echo Este script facilita la ejecución de pruebas automatizadas.
echo.
echo Requisitos:
echo   - Java 11 o superior
echo   - Maven 3.6.0 o superior
echo   - API REST en ejecución
echo.
goto :eof
