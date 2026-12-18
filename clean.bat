@echo off
setlocal
pushd "%~dp0" || exit /b 1

latexmk -c scutthesis.tex
if errorlevel 1 (
    echo Cleanup failed. Check that latexmk is installed and available on PATH.
    popd
    pause
    exit /b 1
)

popd
exit /b 0
