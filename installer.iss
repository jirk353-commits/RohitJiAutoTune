[Setup]
AppName=Rohit Ji AutoTune
AppVersion=1.0.0
AppPublisher=Rohit Ji
DefaultDirName={commoncf64}\VST3
DisableDirPage=yes
DisableProgramGroupPage=yes
OutputBaseFilename=RohitJi-AutoTune-Setup
OutputDir=Output
ArchitecturesInstallIn64BitMode=x64
ArchitecturesAllowed=x64
PrivilegesRequired=admin
Compression=lzma2
SolidCompression=yes

[Files]
Source: "build\RohitJiAutoTune_artefacts\Release\VST3\Rohit Ji AutoTune.vst3\*"; DestDir: "{commoncf64}\VST3\Rohit Ji AutoTune.vst3"; Flags: recursesubdirs ignoreversion
