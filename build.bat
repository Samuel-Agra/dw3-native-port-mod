@echo off
setlocal
cd /d "%~dp0" || exit /b 1
set "LLVM_MINGW=%CD%\third_party\llvm-mingw-20250114-ucrt-x86_64"
set "PATH=%PATH%;%ProgramFiles%\Git\usr\bin"
set "PYTHONUTF8=1"
echo Compilando o jogo em 64 bits. A primeira compilacao pode levar alguns minutos...
python -u build.py --x64
if errorlevel 1 (
    echo Falha na compilacao. Confira as mensagens acima.
    if not defined DW3_BATCH_TEST pause
    exit /b 1
)
echo Compilacao concluida em build-x64\dw2003.exe
