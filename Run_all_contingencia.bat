@echo off
rem Este archivo batch ejecuta los scripts de contingencia/limpieza en el directorio actual.
setlocal EnableDelayedExpansion

set "SERVER=DESKTOP-0H5C4KV"
set "AUTH=-E"
set "SQLCMD=sqlcmd -f 65001 -C"
set "SCRIPTS_DIR=%~dp0"
set "DB=GenDic"

echo.
echo ==========================================
echo Contingencia 1: Eliminar Jobs
echo ==========================================
%SQLCMD% -S "%SERVER%" %AUTH% -d msdb -i "%SCRIPTS_DIR%P01R01_BD_A_Jobs.sql" -b
if errorlevel 1 goto error
echo [OK] Contingencia 1 ejecutada con exito.

echo.
echo ==========================================
echo Contingencia 2: Eliminar Triggers
echo ==========================================
%SQLCMD% -S "%SERVER%" %AUTH% -d "%DB%" -i "%SCRIPTS_DIR%P01R01_BD_B_Tiggers.sql" -b
if errorlevel 1 goto error
echo [OK] Contingencia 2 ejecutada con exito.

echo.
echo ==========================================
echo Contingencia 3: Eliminar SPs
echo ==========================================
%SQLCMD% -S "%SERVER%" %AUTH% -d "%DB%" -i "%SCRIPTS_DIR%P01R01_BD_C_SPS.sql" -b
if errorlevel 1 goto error
echo [OK] Contingencia 3 ejecutada con exito.

echo.
echo ==========================================
echo Contingencia 4: Eliminar Vistas
echo ==========================================
%SQLCMD% -S "%SERVER%" %AUTH% -d "%DB%" -i "%SCRIPTS_DIR%P01R01_BD_D_Views.sql" -b
if errorlevel 1 goto error
echo [OK] Contingencia 4 ejecutada con exito.

echo.
echo ==========================================
echo Contingencia 5: Vaciar Tablas
echo ==========================================
%SQLCMD% -S "%SERVER%" %AUTH% -d "%DB%" -i "%SCRIPTS_DIR%P01R01_BD__E_lIMPIEZA.sql" -b
if errorlevel 1 goto error
echo [OK] Contingencia 5 ejecutada con exito.

echo.
echo ==========================================
echo Contingencia 6: Eliminar Tablas
echo ==========================================
%SQLCMD% -S "%SERVER%" %AUTH% -d "%DB%" -i "%SCRIPTS_DIR%P01R01_BD__F_TABLA.sql" -b
if errorlevel 1 goto error
echo [OK] Contingencia 6 ejecutada con exito.

echo.
echo ==========================================
echo Contingencia 7: Eliminar base de datos
echo ==========================================
%SQLCMD% -S "%SERVER%" %AUTH% -d master -i "%SCRIPTS_DIR%P01R01_BD__G_lIMPIEZA.sql" -b
if errorlevel 1 goto error
echo [OK] Contingencia 7 ejecutada con exito.

echo.
echo ==========================================
echo EXITO: Todos los scripts de contingencia se ejecutaron correctamente.
echo ==========================================
goto end

:error
echo.
echo ==========================================
echo ERROR: Fallo la ejecucion de un script de contingencia. Revisa el mensaje anterior.
echo ==========================================
endlocal
cmd /k
exit /b 1

:end
endlocal
cmd /k