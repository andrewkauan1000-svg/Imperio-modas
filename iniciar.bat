@echo off
chcp 65001 >nul 2>nul
title Imperio Modas - Servidor Local
echo.
echo ================================================
echo        IMPERIO MODAS - Servidor Local
echo ================================================
echo.

REM Tenta encontrar Node.js em locais comuns
set "NODEPATH="
where node >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    set "NODEPATH=node"
    goto :found
)

if exist "C:\Program Files\nodejs\node.exe" (
    set "PATH=C:\Program Files\nodejs;%PATH%"
    set "NODEPATH=node"
    goto :found
)

if exist "%LOCALAPPDATA%\Programs\nodejs\node.exe" (
    set "PATH=%LOCALAPPDATA%\Programs\nodejs;%PATH%"
    set "NODEPATH=node"
    goto :found
)

if exist "%APPDATA%\npm\node.exe" (
    set "PATH=%APPDATA%\npm;%PATH%"
    set "NODEPATH=node"
    goto :found
)

echo [ERRO] Node.js nao encontrado!
echo.
echo Voce precisa REINSTALAR o Node.js:
echo.
echo 1. Baixe em: https://nodejs.org/pt-br/download/
echo 2. Na instalacao, MARQUE a opcao "Add to PATH"
echo 3. Reinicie o computador
echo 4. Tente novamente
echo.
pause
exit /b 1

:found
echo [OK] Node.js encontrado
echo.

REM Limpa cache do Next.js para evitar conflitos
if exist ".next" (
    echo [INFO] Limpando cache antigo...
    rmdir /s /q ".next" 2>nul
    echo [OK] Cache limpo
    echo.
)

REM Verifica se node_modules existe
if not exist "node_modules" (
    echo [INFO] Instalando dependencias... aguarde...
    echo.
    call npm install
    if %ERRORLEVEL% NEQ 0 (
        echo.
        echo [ERRO] Falha ao instalar. Tente manualmente:
        echo   1. Abra o CMD como Administrador
        echo   2. Navegue ate esta pasta
        echo   3. Digite: npm install
        echo.
        pause
        exit /b 1
    )
    echo.
    echo [OK] Dependencias instaladas!
    echo.
)

REM Cria pasta de imagens
if not exist "public\images" (
    mkdir "public\images" 2>nul
    echo [OK] Pasta public\images criada
    echo.
)

echo ================================================
echo    SERVIDOR INICIANDO...
echo ================================================
echo.
echo    LOJA:  http://localhost:3000
echo    ADMIN: http://localhost:3000/admin
echo.
echo    Login Admin: admin / admin123
echo.
echo    Para PARAR: feche esta janela
echo ================================================
echo.

REM Abre navegador apos 4 segundos
start "" cmd /c "timeout /t 4 /nobreak >nul && start http://localhost:3000"

REM Inicia servidor
call npm run dev

pause
