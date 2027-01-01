; Instalador de Baquiano para Windows 10/11 de 64 bits. Por usuario: no pide permisos de administrador.
; Los datos los guarda el navegador: actualizar o desinstalar no los toca.
Unicode true
SetCompressor /SOLID lzma
!include MUI2.nsh
!include LogicLib.nsh
!include x64.nsh
!include WinVer.nsh

!define CLAVE "Software\Microsoft\Windows\CurrentVersion\Uninstall\Baquiano"
Name "Baquiano"
OutFile "${SALIDA}"
InstallDir "$LOCALAPPDATA\Programs\Baquiano"
RequestExecutionLevel user
BrandingText "Baquiano ${VERSION}"
VIProductVersion "${VERSION}.0"
VIAddVersionKey "ProductName" "Baquiano"
VIAddVersionKey "FileDescription" "Instalador de Baquiano"
VIAddVersionKey "FileVersion" "${VERSION}"
VIAddVersionKey "LegalCopyright" "Baquiano"

!define MUI_ICON "${ICONO}"
!define MUI_UNICON "${ICONO}"
!define MUI_FINISHPAGE_RUN "$INSTDIR\Baquiano.exe"
!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "Spanish"

Function .onInit
  ${IfNot} ${RunningX64}
  ${OrIfNot} ${AtLeastWin10}
    MessageBox MB_OK|MB_ICONSTOP "Baquiano necesita Windows 10 u 11 de 64 bits." /SD IDOK
    Abort
  ${EndIf}
FunctionEnd

Section
  SetOutPath "$INSTDIR"
  File "${ORIGEN}\index.html"
  RMDir /r "$INSTDIR\img"
  RMDir /r "$INSTDIR\fonts"
  File /r "${ORIGEN}\img"
  File /r "${ORIGEN}\fonts"
  File "${ORIGEN}\Baquiano.exe"
  WriteUninstaller "$INSTDIR\Desinstalar.exe"
  CreateShortcut "$DESKTOP\Baquiano.lnk" "$INSTDIR\Baquiano.exe"
  CreateShortcut "$SMPROGRAMS\Baquiano.lnk" "$INSTDIR\Baquiano.exe"
  WriteRegStr HKCU "${CLAVE}" "DisplayName" "Baquiano"
  WriteRegStr HKCU "${CLAVE}" "DisplayVersion" "${VERSION}"
  WriteRegStr HKCU "${CLAVE}" "Publisher" "Baquiano"
  WriteRegStr HKCU "${CLAVE}" "DisplayIcon" "$INSTDIR\Baquiano.exe"
  WriteRegStr HKCU "${CLAVE}" "InstallLocation" "$INSTDIR"
  WriteRegStr HKCU "${CLAVE}" "UninstallString" '"$INSTDIR\Desinstalar.exe"'
  WriteRegDWORD HKCU "${CLAVE}" "NoModify" 1
  WriteRegDWORD HKCU "${CLAVE}" "NoRepair" 1
SectionEnd

Section "Uninstall"
  Delete "$DESKTOP\Baquiano.lnk"
  Delete "$SMPROGRAMS\Baquiano.lnk"
  Delete "$INSTDIR\index.html"
  RMDir /r "$INSTDIR\img"
  RMDir /r "$INSTDIR\fonts"
  Delete "$INSTDIR\Baquiano.exe"
  Delete "$INSTDIR\Desinstalar.exe"
  SetOutPath "$TEMP"
  RMDir "$INSTDIR"
  DeleteRegKey HKCU "${CLAVE}"
SectionEnd
