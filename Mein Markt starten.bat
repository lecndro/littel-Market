@echo off
rem Startet "Mein Markt" sofort im Vollbild als eigenes App-Fenster.
rem Ein eigenes Browser-Profil sorgt dafuer, dass immer ein neues Fenster startet -
rem sonst ignoriert ein bereits laufender Edge/Chrome den Vollbild-Schalter.
rem --allow-file-access-from-files: noetig, damit die 3D-Figuren (figuren\ara\*.glb) von der Festplatte geladen werden duerfen.
set "SPIEL=%~dp0index.html"
set "URL=file:///%SPIEL:\=/%"
set "PROFIL=%LOCALAPPDATA%\MeinMarkt\Browserprofil"
set "FLAGS=--app="%URL%" --start-fullscreen --allow-file-access-from-files --user-data-dir="%PROFIL%" --no-first-run --no-default-browser-check"

if exist "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" (start "" "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" %FLAGS% & exit /b)
if exist "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe" (start "" "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe" %FLAGS% & exit /b)
if exist "%ProgramFiles%\Google\Chrome\Application\chrome.exe" (start "" "%ProgramFiles%\Google\Chrome\Application\chrome.exe" %FLAGS% & exit /b)
if exist "%LOCALAPPDATA%\Google\Chrome\Application\chrome.exe" (start "" "%LOCALAPPDATA%\Google\Chrome\Application\chrome.exe" %FLAGS% & exit /b)
rem Kein Edge/Chrome gefunden: im Standardbrowser oeffnen (Vollbild dann per Klick; Figuren dann ggf. nur die einfachen)
start "" "%SPIEL%"
