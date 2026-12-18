@echo off
setlocal
pushd "%~dp0" || exit /b 1

for %%T in (latexmk xelatex biber) do (
    where %%T >nul 2>&1 || (
        echo Cannot find %%T. Check your TeX installation and PATH.
        goto failed
    )
)

latexmk -xelatex -synctex=1 -interaction=nonstopmode -file-line-error -halt-on-error scutthesis.tex
if errorlevel 1 goto failed
if not exist scutthesis.pdf goto failed
if not exist scutthesis.synctex.gz goto failed

popd
exit /b 0

:failed
echo Build failed. Check the messages above.
popd
pause
exit /b 1
