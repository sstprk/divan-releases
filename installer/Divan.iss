#define Version "0.5.0"
[Setup]
AppId=Divan.Personal.Windows
AppName=Divan
AppVersion={#Version}
AppVerName=Divan {#Version}
AppPublisher=Divan
DefaultDirName={localappdata}\Programs\Divan
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
UsePreviousAppDir=yes
DisableWelcomePage=yes
DisableDirPage=yes
DisableProgramGroupPage=yes
DisableReadyPage=no
DisableFinishedPage=yes
ShowLanguageDialog=no
WizardStyle=modern
SetupIconFile=Divan.ico
UninstallDisplayIcon={app}\Divan.ico
OutputDir=..\build
OutputBaseFilename=Divan-Kur
Compression=lzma2/fast
SolidCompression=yes
CloseApplications=yes
RestartApplications=no
VersionInfoVersion={#Version}.0
VersionInfoDescription=Divan Kurulumu

[Languages]
Name: "tr"; MessagesFile: "compiler:Languages\Turkish.isl"

[Messages]
ButtonInstall=&Kur ve aç
WizardReady=Divan kurulumu
ReadyLabel1=Divan bu bilgisayara kurulacak ve tarayıcınızda açılacak.
ReadyLabel2b=Başlamak için “Kur ve aç” düğmesine basın.
ReadyLabel2a=Başlamak için “Kur ve aç” düğmesine basın.

[Files]
Source: "..\payload\Divan\program\*"; DestDir: "{app}\program"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "Divan.ico"; DestDir: "{app}"; Flags: ignoreversion; AfterInstall: CheckPackage

[Icons]
Name: "{autodesktop}\Divan"; Filename: "{app}\program\runtime\pythonw.exe"; Parameters: "-B ""{app}\program\start.pyc"""; WorkingDir: "{app}"; IconFilename: "{app}\Divan.ico"; Comment: "Divan hukuk çalışma alanını aç"
Name: "{userprograms}\Divan"; Filename: "{app}\program\runtime\pythonw.exe"; Parameters: "-B ""{app}\program\start.pyc"""; WorkingDir: "{app}"; IconFilename: "{app}\Divan.ico"; Comment: "Divan hukuk çalışma alanını aç"

[Run]
Filename: "{app}\program\runtime\pythonw.exe"; Parameters: "-B ""{app}\program\start.pyc"""; WorkingDir: "{app}"; Flags: nowait skipifsilent

[UninstallDelete]
Type: files; Name: "{app}\active.json"
Type: filesandordirs; Name: "{app}\versions"

[Code]
function UpdateReadyMemo(Space, NewLine, MemoUserInfoInfo, MemoDirInfo, MemoTypeInfo, MemoComponentsInfo, MemoGroupInfo, MemoTasksInfo: String): String;
begin
  Result := 'Divan’ı daha sonra masaüstündeki terazi simgesinden veya Başlat menüsünden açabilirsiniz.' + NewLine + NewLine +
    'İlk denemede “Örnek dosyayla dene” seçeneğini kullanın.' + NewLine + NewLine +
    'Bu bir deneme sürümüdür. Arşiv ve yedekler şifrelenmez. Gerçek müvekkil bilgisi girmeyin.';
end;

procedure CheckPackage();
var
  Code: Integer;
begin
  WizardForm.StatusLabel.Caption := 'Divan kontrol ediliyor…';
  if not Exec(ExpandConstant('{app}\program\runtime\python.exe'), '-B check.pyc',
    ExpandConstant('{app}\program'), SW_HIDE, ewWaitUntilTerminated, Code) or (Code <> 0) then
    RaiseException('Divan denetimi tamamlanamadı. Kurulumu tekrar deneyin.');
end;
