[Setup]
; Información básica
AppName=UnifySuite
AppVersion=1.9.0
AppPublisher=Alan Dave
DefaultDirName={autopf}\UnifySuite
DefaultGroupName=UnifySuite
SetupIconFile=assets\hub\UnifySuite.ico
Compression=lzma
SolidCompression=yes
OutputDir=Output
OutputBaseFilename=UnifySuiteInstaller

; --- MEJORAS DE RUTA Y UX ---
; Permite que el usuario cambie la ruta (esto es por defecto, pero se asegura con DisableDirPage=no)
DisableDirPage=no
; Si el usuario ya lo instaló antes, recordará la ruta anterior
UsePreviousAppDir=yes
; Evita que se instale en la raíz de una unidad (ej: C:\) sin una subcarpeta
AppendDefaultDirName=yes

[Languages]
Name: "spanish"; MessagesFile: "compiler:Languages\Spanish.isl"
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
; Usamos ignoreversion para que siempre sobrescriba archivos viejos en actualizaciones
Source: "dist\UnifySuite\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{autoprograms}\UnifySuite"; Filename: "{app}\UnifySuite.exe"
Name: "{autodesktop}\UnifySuite"; Filename: "{app}\UnifySuite.exe"; Tasks: desktopicon

[Run]
; Flags recomendados para evitar problemas de permisos al lanzar la app tras instalar
Filename: "{app}\UnifySuite.exe"; Description: "{cm:LaunchProgram,UnifySuite}"; Flags: nowait postinstall skipifsilent runasoriginaluser
