@echo on

set /p PassPhrase=Entrez votre passphrase GPG :

:: 1. Commit pour rust/
@echo.
@echo ====~~ Commit pour rust/ ~~====
@echo.
@echo %PassPhrase% | gpg --passphrase-fd 0 --clearsign --output - NUL
git add rust/
@echo %PassPhrase% | gpg --passphrase-fd 0 --clearsign --output - NUL
git commit -S -m "add rust"

:: 2. Commit pour tests/
@echo.
@echo ====~~ Commit pour tests/ ~~====
@echo.
@echo %PassPhrase% | gpg --passphrase-fd 0 --clearsign --output - NUL
git add tests/
@echo %PassPhrase% | gpg --passphrase-fd 0 --clearsign --output - NUL
git commit -S -m "testing Rust"

:: 2. Commit pour doc/
@echo.
@echo ====~~ Commit pour doc/ ~~====
@echo.
@echo %PassPhrase% | gpg --passphrase-fd 0 --clearsign --output - NUL
git add doc/
@echo %PassPhrase% | gpg --passphrase-fd 0 --clearsign --output - NUL
git commit -S -m "doc"

:: 3. Commit pour le reste
@echo.
@echo ====~~ Commit pour le reste ~~====
@echo.
@echo %PassPhrase% | gpg --passphrase-fd 0 --clearsign --output - NUL
git add .
@echo %PassPhrase% | gpg --passphrase-fd 0 --clearsign --output - NUL
git commit -S -m "update design"

