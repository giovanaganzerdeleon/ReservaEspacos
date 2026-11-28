@echo off
title Sistema de Reservas
color 0A

echo ==========================================
echo       SISTEMA DE RESERVAS
echo ==========================================
echo.

set "ROOT=%~dp0"
set "BACKEND=%ROOT%backend"
set "FRONTEND=%ROOT%frontend"

:: INICIAR BACKEND
echo [1/2] Iniciando Backend Spring Boot...

start "BACKEND - SPRING BOOT" cmd /k "cd /d "%BACKEND%" && if exist mvnw.cmd (call mvnw.cmd spring-boot:run) else (mvn spring-boot:run)"

:: Aguarda o backend inicializar
echo Aguardando inicializacao do backend...
timeout /t 15 /nobreak >nul

:: INICIAR FRONTEND
echo [2/2] Iniciando Frontend...

start "FRONTEND" cmd /k "cd /d "%FRONTEND%" && python -m http.server 5500"

:: Aguarda o frontend
timeout /t 3 /nobreak >nul

:: ABRIR NAVEGADOR
start http://localhost:5500

echo.
echo ==========================================
echo   BACKEND E FRONTEND INICIADOS!
echo ==========================================
echo.
echo Backend: http://localhost:8080
echo Frontend: http://localhost:5500
echo.

pause