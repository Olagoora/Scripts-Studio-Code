@echo on
@setlocal enabledelayedexpansion

:: Demander la passphrase une seule fois (masquée via PowerShell)
for /f "delims=" %%P in ('powershell -Command "Read-Host -AsSecureString | ConvertFrom-SecureString | Out-String"') do (
    set "PassPhrase=%%P"
)

:: Boucle sur les arguments (paires de "dossier", "message")
:loop
if "%~1"=="" goto check_last_arg

:: Extraire le dossier (1er argument de la paire)
set "folder=%~1"
:: Enlever les guillemets et parenthèses
set "folder=!folder:~1,-2!"

:: Extraire le message (2ème argument de la paire)
shift
set "message=%~1"
:: Enlever les guillemets et parenthèses
set "message=!message:~1,-2!"

:: Afficher le dossier et le message
@echo.
echo ==== Commit pour !folder! ====
@echo.

:: Mémoriser la passphrase avant git add
@echo %PassPhrase% | @gpg --passphrase-fd 0 --clearsign --output - @NUL > @NUL 2>&1

:: Ajouter les fichiers du dossier
git add !folder!

:: Mémoriser la passphrase après git add
@echo %PassPhrase% | @gpg --passphrase-fd 0 --clearsign --output - @NUL > @NUL 2>&1

:: Faire le commit signé
git commit -S -m "!message!"

:: Mémoriser la passphrase après git commit
@echo %PassPhrase% | @gpg --passphrase-fd 0 --clearsign --output - @NUL > @NUL 2>&1

:: Passer à la paire suivante
shift
goto loop

:check_last_arg
:: Commit pour le reste (si le dernier argument est ".")
if "%~1"=="(.," (
    shift
    set "message=%~1"
    :: Enlever les guillemets et la parenthèse finale
    set "message=!message:~1,-2!"

    @echo.
    echo ==== Commit pour le reste ====
    @echo.

    :: Mémoriser la passphrase avant git add
    @echo %PassPhrase% | @gpg --passphrase-fd 0 --clearsign --output - @NUL > @NUL 2>&1

    :: Ajouter tous les fichiers
    git add .

    :: Mémoriser la passphrase après git add
    @echo %PassPhrase% | @gpg --passphrase-fd 0 --clearsign --output - @NUL > @NUL 2>&1

    :: Faire le commit signé
    git commit -S -m "!message!"

    :: Mémoriser la passphrase après git commit
    @echo %PassPhrase% | @gpg --passphrase-fd 0 --clearsign --output - @NUL > @NUL 2>&1
)

