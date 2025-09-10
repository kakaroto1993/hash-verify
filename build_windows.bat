@echo off
echo Construindo HashVerify para Windows...

REM Verificar se o Python está instalado
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo Python não encontrado! Instale o Python 3.8+ primeiro.
    pause
    exit /b 1
)

REM Criar ambiente virtual se não existir
if not exist venv (
    echo Criando ambiente virtual...
    python -m venv venv
)

REM Ativar ambiente virtual
echo Ativando ambiente virtual...
call venv\Scripts\activate.bat

REM Instalar dependências
echo Instalando dependências...
pip install --upgrade pip
pip install -r requirements.txt

REM Criar executável com PyInstaller
echo Criando executável...
pyinstaller --onefile --windowed --icon=icon.ico --name="HashVerify" verifica_hash.py

REM Verificar se a compilação foi bem-sucedida
if exist dist\HashVerify.exe (
    echo.
    echo ✓ Compilação bem-sucedida!
    echo Executável criado em: dist\HashVerify.exe
    echo.
    echo Deseja testar o executável? (S/N)
    set /p resposta=
    if /i "%resposta%"=="S" (
        start dist\HashVerify.exe
    )
) else (
    echo.
    echo ✗ Erro na compilação!
    echo Verifique as mensagens acima para mais detalhes.
)

echo.
pause