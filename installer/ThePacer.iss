; Inno Setup script, built by the CI workflow (see .github/workflows/build.yml)
[Setup]
AppId={{3B8E5D17-C2A4-4F96-9E0B-71D4A6C3E852}
AppName=ThePacer
AppVersion=0.1.0
AppPublisher=uFx
DefaultDirName={autopf}\ThePacer
DisableProgramGroupPage=yes
SourceDir=..
OutputDir=installer\Output
OutputBaseFilename=ThePacer-Setup
Compression=lzma2
SolidCompression=yes
ArchitecturesAllowed=x64
ArchitecturesInstallIn64BitMode=x64
PrivilegesRequired=admin

[Types]
Name: "full"; Description: "Full installation"
Name: "custom"; Description: "Custom installation"; Flags: iscustom

[Components]
Name: "vst3"; Description: "VST3 plugin"; Types: full custom; Flags: fixed
Name: "standalone"; Description: "Standalone application"; Types: full

[Files]
Source: "dist\VST3\ThePacer.vst3\*"; DestDir: "{commoncf64}\VST3\ThePacer.vst3"; Flags: recursesubdirs createallsubdirs ignoreversion; Components: vst3
Source: "dist\Standalone\ThePacer.exe"; DestDir: "{app}"; Flags: ignoreversion skipifsourcedoesntexist; Components: standalone

[Icons]
Name: "{autoprograms}\ThePacer"; Filename: "{app}\ThePacer.exe"; Components: standalone
