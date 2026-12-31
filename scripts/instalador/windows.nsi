; Instalador de Circuitos Orlando para Windows 10/11 de 64 bits. Por usuario: no pide permisos de administrador.
; Los circuitos los guarda el navegador: actualizar o desinstalar no los toca.
Unicode true
SetCompressor /SOLID lzma
!include MUI2.nsh
!include LogicLib.nsh
!include x64.nsh
!include WinVer.nsh

!define CLAVE "Software\Microsoft\Windows\CurrentVersion\Uninstall\CircuitosOrlando"
Name "Circuitos Orlando"
OutFile "${SALIDA}"
InstallDir "$LOCALAPPDATA\Programs\CircuitosOrlando"
RequestExecutionLevel user
BrandingText "Circuitos Orlando ${VERSION}"
VIProductVersion "${VERSION}.0"
VIAddVersionKey "ProductName" "Circuitos Orlando"
VIAddVersionKey "FileDescription" "Instalador de Circuitos Orlando"
VIAddVersionKey "FileVersion" "${VERSION}"
VIAddVersionKey "LegalCopyright" "Circuitos Orlando"

!define MUI_ICON "${ICONO}"
!define MUI_UNICON "${ICONO}"
!define MUI_FINISHPAGE_RUN "$INSTDIR\Circuitos Orlando.exe"
!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "Spanish"

Function .onInit
  ${IfNot} ${RunningX64}
  ${OrIfNot} ${AtLeastWin10}
    MessageBox MB_OK|MB_ICONSTOP "Circuitos Orlando necesita Windows 10 u 11 de 64 bits." /SD IDOK
    Abort
  ${EndIf}
FunctionEnd

Section
  SetOutPath "$INSTDIR"
  File "${ORIGEN}\index.html"
  RMDir /r "$INSTDIR\img"
  File /r "${ORIGEN}\img"
  File "${ORIGEN}\Circuitos Orlando.exe"
  WriteUninstaller "$INSTDIR\Desinstalar.exe"
  CreateShortcut "$DESKTOP\Circuitos Orlando.lnk" "$INSTDIR\Circuitos Orlando.exe"
  CreateShortcut "$SMPROGRAMS\Circuitos Orlando.lnk" "$INSTDIR\Circuitos Orlando.exe"
  WriteRegStr HKCU "${CLAVE}" "DisplayName" "Circuitos Orlando"
  WriteRegStr HKCU "${CLAVE}" "DisplayVersion" "${VERSION}"
  WriteRegStr HKCU "${CLAVE}" "Publisher" "Circuitos Orlando"
  WriteRegStr HKCU "${CLAVE}" "DisplayIcon" "$INSTDIR\Circuitos Orlando.exe"
  WriteRegStr HKCU "${CLAVE}" "InstallLocation" "$INSTDIR"
  WriteRegStr HKCU "${CLAVE}" "UninstallString" '"$INSTDIR\Desinstalar.exe"'
  WriteRegDWORD HKCU "${CLAVE}" "NoModify" 1
  WriteRegDWORD HKCU "${CLAVE}" "NoRepair" 1
SectionEnd

Section "Uninstall"
  Delete "$DESKTOP\Circuitos Orlando.lnk"
  Delete "$SMPROGRAMS\Circuitos Orlando.lnk"
  Delete "$INSTDIR\index.html"
  RMDir /r "$INSTDIR\img"
  Delete "$INSTDIR\Circuitos Orlando.exe"
  Delete "$INSTDIR\Desinstalar.exe"
  SetOutPath "$TEMP"
  RMDir "$INSTDIR"
  DeleteRegKey HKCU "${CLAVE}"
SectionEnd
