@echo off
setlocal
title Copiar musicas do pendrive para a rockola
rem Copia rapida pelo cmd (robocopy, ja vem no Windows 7). So copia arquivos NOVOS:
rem o que ja existe no PC com o mesmo nome e pulado. Nada e apagado nem substituido.
rem Uso: COPIAR MUSICAS.bat  ou  COPIAR MUSICAS.bat "E:\NOVAS" "D:\MUSICA"

set "ORIGEM=%~1"
set "DESTINO=%~2"
set "MEMORIA=%~dp0destino_%COMPUTERNAME%.txt"

if "%ORIGEM%"=="" if exist "%~dp0NOVAS\" set "ORIGEM=%~dp0NOVAS"
if "%ORIGEM%"=="" (
    echo Pasta das musicas NOVAS no pendrive ^(ex.: E:\NOVAS^):
    set /p "ORIGEM=> "
)
if "%DESTINO%"=="" if exist "%MEMORIA%" set /p DESTINO=<"%MEMORIA%"
if not "%DESTINO%"=="" (
    echo Pasta de musicas deste PC: %DESTINO%
    set "RESP="
    set /p "RESP=Usar essa pasta? (S/N) "
)
if /i "%RESP%"=="N" set "DESTINO="
if "%DESTINO%"=="" (
    echo Pasta de musicas DESTE PC ^(ex.: D:\MUSICA^):
    set /p "DESTINO=> "
)
set "ORIGEM=%ORIGEM:"=%"
set "DESTINO=%DESTINO:"=%"
if "%ORIGEM:~-1%"=="\" set "ORIGEM=%ORIGEM:~0,-1%"
if "%DESTINO:~-1%"=="\" set "DESTINO=%DESTINO:~0,-1%"

if not exist "%ORIGEM%\" ( echo. & echo ERRO: pasta nao encontrada: %ORIGEM% & goto fim )
if not exist "%DESTINO%\" ( echo. & echo ERRO: pasta nao encontrada: %DESTINO% & goto fim )
if /i "%ORIGEM%"=="%DESTINO%" ( echo. & echo ERRO: origem e destino sao a mesma pasta. & goto fim )
> "%MEMORIA%" echo %DESTINO%

echo.
echo  DE:   %ORIGEM%
echo  PARA: %DESTINO%
echo  So arquivos novos (os que ja existem no PC sao pulados).
set "RESP="
set /p "RESP=Copiar agora? (S/N) "
if /i not "%RESP%"=="S" goto fim

if not exist "%~dp0relatorios\" mkdir "%~dp0relatorios"
set "LOG=%~dp0relatorios\copia_%COMPUTERNAME%.txt"
echo.
robocopy "%ORIGEM%" "%DESTINO%" /E /XC /XN /XO /MT:8 /R:1 /W:1 /NP /NDL /XF desktop.ini Thumbs.db *.part /XD "System Volume Information" "$RECYCLE.BIN" relatorios /TEE /LOG:"%LOG%"
if errorlevel 8 ( echo. & echo ATENCAO: alguns arquivos NAO foram copiados. Veja %LOG% ) else ( echo. & echo Pronto! Copia terminada. Registro em %LOG% )

:fim
echo.
pause