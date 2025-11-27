; Contador de Palabras - Instalador Inno Setup corregido
[Setup]
AppName=Contador de Palabras
AppVersion=1.0.0
DefaultDirName={pf64}\ContadorPalabras
DefaultGroupName=Contador de Palabras
OutputBaseFilename=contador_palabras_installer
ArchitecturesInstallIn64BitMode=x64
Compression=lzma2
SolidCompression=yes
DisableProgramGroupPage=no
UninstallDisplayIcon={app}\contador_gui.exe
SetupLogging=yes

; No es necesario definir "SilentInstall=..." — Inno soporta /SILENT /VERYSILENT por defecto.

[Tasks]
Name: "desktopicon"; Description: "Crear acceso directo en el Escritorio"; Flags: unchecked
Name: "startmenuicon"; Description: "Crear acceso directo en el Menú Inicio"; Flags: unchecked
Name: "addtopath"; Description: "Agregar Contador al PATH (recomendado)"; Flags: unchecked

[Files]
Source: "dist\contador_cli.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "dist\contador_gui.exe"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
; Atajos condicionados por Tasks
Name: "{userdesktop}\Contador de Palabras (GUI)"; Filename: "{app}\contador_gui.exe"; Tasks: desktopicon
Name: "{group}\Contador de Palabras (GUI)"; Filename: "{app}\contador_gui.exe"; Tasks: startmenuicon

; Acceso directo al CLI en el menú inicio (opcional)
Name: "{group}\Contador CLI"; Filename: "{app}\contador_cli.exe"; Tasks: startmenuicon

[Registry]
; Añadir la carpeta de instalación al PATH del sistema si el usuario activa la tarea addtopath
; Usamos expandsz para que Windows expanda variables si fuera necesario
Root: HKLM; Subkey: "SYSTEM\CurrentControlSet\Control\Session Manager\Environment"; ValueType: expandsz; ValueName: "Path"; ValueData: "{olddata};{app}"; Flags: preservestringtype; Tasks: addtopath

[Run]
; Ejecutar el CLI post-instalación y mostrar su salida (no hidden).
; Usamos postinstall para que aparezca como acción final (checkbox) y skipifsilent para no ejecutarlo en instalaciones silenciosas.
Filename: "{app}\contador_cli.exe"; Parameters: "--version"; Description: "Mostrar versión (verificación)"; Flags: postinstall nowait skipifsilent

[UninstallDelete]
Type: files; Name: "{app}\contador_cli.exe"
Type: files; Name: "{app}\contador_gui.exe"
