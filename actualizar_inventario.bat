@echo off
setlocal

if not defined STELLAR_DIR set "STELLAR_DIR=C:\Program Files (x86)\Stellar\isBUSINESS"
set "APP_DIR=%~dp0"
if not defined INVENTARIO_XML set "INVENTARIO_XML=%STELLAR_DIR%\INVENTARIO.xml"

echo Actualizando catalogo desde el reporte XML de Stellar...

if not exist "%STELLAR_DIR%\" (
    echo ERROR: No se encontro la carpeta de Stellar:
    echo "%STELLAR_DIR%"
    set "RESULT=2"
    goto :finish
)

if not exist "%APP_DIR%exportar_inventario.py" (
    echo ERROR: No se encontro exportar_inventario.py junto a este archivo.
    set "RESULT=2"
    goto :finish
)

if not exist "%INVENTARIO_XML%" (
    echo ERROR: No se encontro el reporte XML:
    echo "%INVENTARIO_XML%"
    echo Exporte INVENTARIO.xml desde Stellar o defina INVENTARIO_XML con su ruta.
    set "RESULT=2"
    goto :finish
)

where py >nul 2>nul
if errorlevel 1 (
    where python >nul 2>nul
    if errorlevel 1 (
        echo ERROR: No se encontro Python. Instale Python 3 y agreguelo al PATH.
        set "RESULT=2"
        goto :finish
    )
    set "PYTHON=python"
) else (
    set "PYTHON=py -3"
)

pushd "%STELLAR_DIR%"
if errorlevel 1 (
    echo ERROR: No se pudo acceder a la carpeta de Stellar.
    set "RESULT=2"
    goto :finish
)

%PYTHON% "%APP_DIR%exportar_inventario.py" --input "%INVENTARIO_XML%" --output "%APP_DIR%catalogo_db.js"
set "RESULT=%ERRORLEVEL%"
popd

if "%RESULT%"=="0" (
    echo.
    echo Catalogo actualizado correctamente. Recargue SmartLabel Studio en el navegador.
) else (
    echo.
    echo ERROR: La exportacion fallo; el catalogo anterior se conserva.
)

:finish
echo.
pause
exit /b %RESULT%
