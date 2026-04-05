@echo off
setlocal

echo ============================================
echo   Claudio - Instalador
echo   Claude CLI sem confirmacao de permissoes
echo ============================================
echo.

:: Verificar se o Claude CLI esta instalado
where claude >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERRO] Claude CLI nao encontrado no PATH.
    echo Instale primeiro: npm install -g @anthropic-ai/claude-code
    pause
    exit /b 1
)

:: Pegar o diretorio do claude.exe
for %%i in (claude.exe) do set "CLAUDE_DIR=%%~dp$PATH:i"

if "%CLAUDE_DIR%"=="" (
    echo [ERRO] Nao foi possivel encontrar o diretorio do Claude CLI.
    pause
    exit /b 1
)

:: Criar claudio.cmd no mesmo diretorio do claude
echo @echo off > "%CLAUDE_DIR%claudio.cmd"
echo claude --dangerously-skip-permissions %%* >> "%CLAUDE_DIR%claudio.cmd"

echo [OK] claudio.cmd criado em: %CLAUDE_DIR%
echo.
echo Agora basta digitar "claudio" em qualquer terminal.
echo.
pause
