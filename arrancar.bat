@echo off
REM Instala y arranca MiAgenda. Doble clic para usarlo.
cd /d "%~dp0"
set NG_CLI_ANALYTICS=false
echo Instalando dependencias (la primera vez tarda un par de minutos)...
call npm install
if errorlevel 1 (
  echo.
  echo Ha fallado npm install. Copia el error y pegaselo a Claude.
  pause
  exit /b 1
)
echo.
echo Arrancando Angular. Se abrira http://localhost:4200 en el navegador.
echo Para pararlo, cierra esta ventana o pulsa Ctrl+C.
call npx ng serve --open
pause
