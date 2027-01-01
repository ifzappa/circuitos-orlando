; Baquiano.exe: abre la página instalada en una ventana propia de Edge o Chrome; si no están, en el navegador predeterminado.
Unicode true
!include LogicLib.nsh
!include WordFunc.nsh
Name "Baquiano"
OutFile "${SALIDA}"
Icon "${ICONO}"
RequestExecutionLevel user
SilentInstall silent
VIProductVersion "${VERSION}.0"
VIAddVersionKey "ProductName" "Baquiano"
VIAddVersionKey "FileDescription" "Baquiano"
VIAddVersionKey "FileVersion" "${VERSION}"
VIAddVersionKey "LegalCopyright" "Baquiano"

!macro BUSCAR RAIZ EXE
  ${If} $0 == ""
    ReadRegStr $0 ${RAIZ} "Software\Microsoft\Windows\CurrentVersion\App Paths\${EXE}" ""
    ${IfNot} ${FileExists} "$0"
      StrCpy $0 ""
    ${EndIf}
  ${EndIf}
!macroend

Section
  StrCpy $0 ""
  !insertmacro BUSCAR HKLM "msedge.exe"
  !insertmacro BUSCAR HKCU "msedge.exe"
  !insertmacro BUSCAR HKLM "chrome.exe"
  !insertmacro BUSCAR HKCU "chrome.exe"
  ${If} $0 != ""
    ${WordReplace} "$EXEDIR\index.html" "%" "%25" "+" $1
    ${WordReplace} "$1" "\" "/" "+" $1
    ${WordReplace} "$1" " " "%20" "+" $1
    ${WordReplace} "$1" "#" "%23" "+" $1
    Exec '"$0" "--app=file:///$1"'
  ${Else}
    ExecShell "open" "$EXEDIR\index.html"
  ${EndIf}
SectionEnd
