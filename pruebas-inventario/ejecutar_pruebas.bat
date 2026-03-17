@echo off
REM Script para ejecutar pruebas de Karate y generar reporte HTML
REM Proyecto: pruebas-inventario
REM Descripción: Ejecuta todas las pruebas del framework Karate usando Maven

setlocal enabledelayedexpansion

REM Colores ANSI (nota: requiere Windows 10+)
set RED=[91m
set GREEN=[92m
set YELLOW=[93m
set BLUE=[94m
set NC=[0m

REM Encabezado
cls
echo.
echo %BLUE%========================================================
echo      EJECUCION DE PRUEBAS KARATE - pruebas-inventario
echo ========================================================%NC%
echo.

REM Obtener directorio actual
set "SCRIPT_DIR=%~dp0"
cd /d "%SCRIPT_DIR%"

echo %YELLOW%Directorio del proyecto: %SCRIPT_DIR%%NC%
echo.

REM Verificar que Maven está instalado
where mvn >nul 2>nul
if %ERRORLEVEL% neq 0 (
    echo %RED%Error: Maven no esta instalado o no esta en el PATH%NC%
    echo Por favor, instala Maven desde: https://maven.apache.org/download.cgi
    exit /b 1
)

REM Verificar que Java está instalado
where java >nul 2>nul
if %ERRORLEVEL% neq 0 (
    echo %RED%Error: Java no esta instalado o no esta en el PATH%NC%
    echo Por favor, instala Java desde: https://www.oracle.com/java/technologies/downloads/
    exit /b 1
)

echo %YELLOW%Versiones instaladas:%NC%
echo.
mvn --version | findstr /R "Apache Maven" | findstr /R "[0-9]\."
java -version 2>&1 | findstr /R "version"
echo.

echo %YELLOW%Limpiando artefactos previos...%NC%
call mvn clean >nul 2>nul

echo %YELLOW%Ejecutando pruebas de Karate...%NC%
echo.

REM Ejecutar las pruebas
call mvn test
if %ERRORLEVEL% neq 0 (
    echo.
    echo %RED%Algunas pruebas fallaron%NC%
    set "TEST_STATUS=1"
) else (
    echo.
    echo %GREEN%Pruebas ejecutadas exitosamente%NC%
    set "TEST_STATUS=0"
)

REM Verificar y mostrar reportes
echo.
echo %YELLOW%Buscando reportes HTML...%NC%

set "TARGET_DIR=%SCRIPT_DIR%target"
set "KARATE_RESULTS=%TARGET_DIR%\karate-reports"
set "SUREFIRE_REPORTS=%TARGET_DIR%\surefire-reports"

if exist "%KARATE_RESULTS%" (
    echo %GREEN%Reportes de Karate encontrados en:%NC%
    echo   %KARATE_RESULTS%
    
    if exist "%KARATE_RESULTS%\karate-summary.html" (
        echo %BLUE%  ^> Reporte principal: %KARATE_RESULTS%\karate-summary.html%NC%
    )
) else (
    echo %YELLOW%No se encontraron reportes de Karate%NC%
)

if exist "%SUREFIRE_REPORTS%" (
    echo %GREEN%Reportes de Surefire encontrados en:%NC%
    echo   %SUREFIRE_REPORTS%
)

REM Mostrar información de target
echo.
echo %YELLOW%Contenido de target\:%NC%
if exist "%TARGET_DIR%" (
    echo %BLUE%Subdirectorios principales:%NC%
    for /d %%D in ("%TARGET_DIR%\*") do (
        echo   ==^> %%~nxD\
    )
) else (
    echo %YELLOW%(Directorio vacio)%NC%
)

REM Mostrar comandos útiles
echo.
echo %BLUE%=====================================================%NC%
echo %BLUE%                  COMANDOS UTILES%NC%
echo %BLUE%=====================================================%NC%
echo.
echo Ejecutar solo un archivo .feature:
echo   %GREEN%mvn test -Dkarate.options="src/test/resources/features/productos.feature"%NC%
echo.
echo Ejecutar un escenario especifico:
echo   %GREEN%mvn test -Dkarate.options="src/test/resources/features/productos.feature:Escenario"%NC%
echo.
echo Ejecutar con nivel debug:
echo   %GREEN%mvn test -Dkarate.options="-d"%NC%
echo.

REM Mostrar resumen final
echo %BLUE%=====================================================%NC%
echo %BLUE%               RESUMEN DE EJECUCION%NC%
echo %BLUE%=====================================================%NC%
echo Fecha/Hora: %date% %time%
echo Directorio: %SCRIPT_DIR%
if %TEST_STATUS% equ 0 (
    echo %GREEN%Estado: EXITOSO%NC%
) else (
    echo %RED%Estado: CON ERRORES%NC%
)
echo Reportes: target\karate-reports
echo %BLUE%=====================================================%NC%
echo.

exit /b %TEST_STATUS%
