@echo off
rem Este archivo batch ejecuta todos los scripts SQL del directorio actual.
setlocal EnableDelayedExpansion

set "SERVER=DESKTOP-0H5C4KV"
set "AUTH=-E"
set "SQLCMD=sqlcmd -f 65001 -C"
set "SCRIPTS_DIR=%~dp0"
set "DB=GenDic"

echo.
echo ==========================================
echo Ejecutando Script 1: Crear base de datos
echo ==========================================
%SQLCMD% -S "%SERVER%" %AUTH% -d master -i "%SCRIPTS_DIR%P01R01_BD_01_CreateDatabase.sql" -b
if errorlevel 1 goto error
echo [OK] Script 1 ejecutado con exito.

echo.
echo ==========================================
echo Ejecutando Script 2: Crear tablas
echo ==========================================
%SQLCMD% -S "%SERVER%" %AUTH% -d "%DB%" -i "%SCRIPTS_DIR%P01R01_BD_02_CreateTables.sql" -b
if errorlevel 1 goto error
echo [OK] Script 2 ejecutado con exito.

echo.
echo ==========================================
echo Ejecutando Script 3: Carga inicial
echo ==========================================
%SQLCMD% -S "%SERVER%" %AUTH% -d "%DB%" -i "%SCRIPTS_DIR%P01R01_BD_03_InitialCharge.sql" -b
if errorlevel 1 goto error
echo [OK] Script 3 ejecutado con exito.

echo.
echo ==========================================
echo Ejecutando Script 4: Crear vistas
echo ==========================================
%SQLCMD% -S "%SERVER%" %AUTH% -d "%DB%" -i "%SCRIPTS_DIR%P01R01_BD_04_Views.sql" -b
if errorlevel 1 goto error
echo [OK] Script 4 ejecutado con exito.

echo.
echo ==========================================
echo Ejecutando Script 5: Procedimientos almacenados
echo ==========================================
%SQLCMD% -S "%SERVER%" %AUTH% -d "%DB%" -i "%SCRIPTS_DIR%P01R01_BD_05_ProcesosAlmacenados.sql" -b
if errorlevel 1 goto error
echo [OK] Script 5 ejecutado con exito.

echo.
echo ==========================================
echo Ejecutando Script 6: Triggers
echo ==========================================
%SQLCMD% -S "%SERVER%" %AUTH% -d "%DB%" -i "%SCRIPTS_DIR%P01R01_BD_06_Trigger.sql" -b
if errorlevel 1 goto error
echo [OK] Script 6 ejecutado con exito.

echo.
echo ==========================================
echo Ejecutando Script 7: Jobs
echo ==========================================
%SQLCMD% -S "%SERVER%" %AUTH% -d "%DB%" -i "%SCRIPTS_DIR%P01R01_BD_07_Jobs.sql" -b
if errorlevel 1 goto error
echo [OK] Script 7 ejecutado con exito.

echo.
echo ==========================================
echo EXITO: Todos los scripts se ejecutaron correctamente.
echo ==========================================
goto end

:error
echo.
echo ==========================================
echo ERROR: Fallo la ejecucion de un script. Revisa el mensaje anterior.
echo ==========================================
endlocal
cmd /k
exit /b 1

:end
endlocal
cmd /k