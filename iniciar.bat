@echo off
chcp 65001 >nul
cd /d "%~dp0"
if not exist node_modules (
  echo Instalando dependencias...
  call npm install
)
if not exist .env (
  copy .env.example .env >nul
  echo Arquivo .env criado. Configure as credenciais antes de iniciar.
)
echo Iniciando Ajude um Focinho...
start "" http://localhost:5173
call npm run dev
pause
