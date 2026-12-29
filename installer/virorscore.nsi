!include "MUI2.nsh"
!include "LogicLib.nsh"
!include "FileFunc.nsh"
!include "x64.nsh"

!ifndef APP_VERSION
  !define APP_VERSION "0.1.0"
!endif
!ifndef PAYLOAD_DIR
  !define PAYLOAD_DIR "..\dist\payload"
!endif

Name "VirorScore"
OutFile "..\dist\VirorScore-Setup.exe"
InstallDir "$PROGRAMFILES64\VirorScore"
InstallDirRegKey HKLM "Software\VirorScore" "InstallDir"
RequestExecutionLevel admin
Unicode true
SetCompressor /SOLID lzma
ShowInstDetails show
ShowUninstDetails show
BrandingText "VirorScore • Score creation environment"

!define MUI_ABORTWARNING
!define MUI_ICON "..\assets\virorscore.ico"
!define MUI_UNICON "..\assets\virorscore.ico"
!define MUI_WELCOMEPAGE_TITLE "VirorScore をインストール"
!define MUI_WELCOMEPAGE_TEXT "楽譜制作の新しいワークスペースへ。$\r$\n$\r$\nVirorScore を PC にセットアップします。既存のスコアファイルは変更しません。"
!define MUI_FINISHPAGE_TITLE "セットアップ完了"
!define MUI_FINISHPAGE_TEXT "VirorScore のインストールが完了しました。$\r$\nスタートメニューから起動できます。"
!define MUI_FINISHPAGE_RUN "$INSTDIR\MuseScore4.exe"
!define MUI_FINISHPAGE_RUN_TEXT "VirorScore を起動する"

!define MUI_UNWELCOMEPAGE_TITLE "VirorScore の削除"
!define MUI_UNWELCOMEPAGE_TEXT "VirorScore をアンインストールします。ユーザープラグインを残すかどうか選択できます。"
!define MUI_UNFINISHPAGE_TITLE "アンインストール完了"
!define MUI_UNFINISHPAGE_TEXT "VirorScore のアンインストールが完了しました。"

!define MUI_PAGE_CUSTOMFUNCTION_PRE WelcomePre
!define MUI_PAGE_HEADER_TEXT "VirorScore"
!define MUI_PAGE_HEADER_SUBTEXT "Notation • Playback • Extensions"

!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_DIRECTORY
Page custom PluginDataPage PluginDataPageLeave
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH

!insertmacro MUI_UNPAGE_WELCOME
UninstPage custom un.PluginDataPage un.PluginDataPageLeave
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_UNPAGE_FINISH

!insertmacro MUI_LANGUAGE "Japanese"
!insertmacro MUI_LANGUAGE "English"

Var KeepPlugins
Var PluginCheck

Function .onInit
  ${IfNot} ${RunningX64}
    MessageBox MB_ICONSTOP "VirorScore の Windows 版は 64-bit Windows が必要です。"
    Abort
  ${EndIf}
FunctionEnd

Function WelcomePre
FunctionEnd

Function PluginDataPage
  !insertmacro MUI_HEADER_TEXT "プラグインデータ" "ユーザーデータの保存先を設定します"
  nsDialogs::Create 1018
  Pop $0
  ${If} $0 == error
    Abort
  ${EndIf}
  ${NSD_CreateLabel} 0 0 100% 24u "VirorScore のプラグイン用フォルダーを作成します。個人用プラグインはアプリ本体と分けて保存します。"
  Pop $1
  ${NSD_CreateLabel} 0 34u 100% 18u "保存先：$APPDATA\VirorScore\Plugins"
  Pop $1
  nsDialogs::Show
FunctionEnd

Function PluginDataPageLeave
FunctionEnd

Section "VirorScore application" SEC_MAIN
  SetOutPath "$INSTDIR"
  File /r "${PAYLOAD_DIR}\*.*"
  CreateDirectory "$APPDATA\VirorScore\Plugins"
  WriteRegStr HKLM "Software\VirorScore" "InstallDir" "$INSTDIR"
  WriteUninstaller "$INSTDIR\Uninstall.exe"

  CreateDirectory "$SMPROGRAMS\VirorScore"
  CreateShortcut "$SMPROGRAMS\VirorScore\VirorScore.lnk" "$INSTDIR\MuseScore4.exe"
  CreateShortcut "$SMPROGRAMS\VirorScore\Uninstall VirorScore.lnk" "$INSTDIR\Uninstall.exe"
  CreateShortcut "$DESKTOP\VirorScore.lnk" "$INSTDIR\MuseScore4.exe"

  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\VirorScore" "DisplayName" "VirorScore"
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\VirorScore" "DisplayVersion" "${APP_VERSION}"
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\VirorScore" "Publisher" "VirorScore Project"
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\VirorScore" "UninstallString" '"$INSTDIR\Uninstall.exe"'
  WriteRegDWORD HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\VirorScore" "NoModify" 1
  WriteRegDWORD HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\VirorScore" "NoRepair" 1
SectionEnd

Function un.onInit
  StrCpy $KeepPlugins 1
FunctionEnd

Function un.PluginDataPage
  !insertmacro MUI_HEADER_TEXT "プラグインを残しますか？" "ユーザー作成データの扱い"
  nsDialogs::Create 1018
  Pop $0
  ${If} $0 == error
    Abort
  ${EndIf}
  ${NSD_CreateLabel} 0 0 100% 28u "個人用プラグインは通常、アプリ本体とは別の場所に保存されています。"
  Pop $1
  ${NSD_CreateCheckbox} 0 40u 100% 18u "ユーザープラグインを残す（推奨）"
  Pop $PluginCheck
  ${NSD_Check} $PluginCheck
  nsDialogs::Show
FunctionEnd

Function un.PluginDataPageLeave
  ${NSD_GetState} $PluginCheck $KeepPlugins
FunctionEnd

Section "Uninstall"
  Delete "$DESKTOP\VirorScore.lnk"
  Delete "$SMPROGRAMS\VirorScore\VirorScore.lnk"
  Delete "$SMPROGRAMS\VirorScore\Uninstall VirorScore.lnk"
  RMDir "$SMPROGRAMS\VirorScore"

  ${If} $KeepPlugins != 1
    RMDir /r "$APPDATA\VirorScore\Plugins"
    RMDir "$APPDATA\VirorScore"
  ${EndIf}

  DeleteRegKey HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\VirorScore"
  DeleteRegKey HKLM "Software\VirorScore"
  RMDir /r "$INSTDIR"
SectionEnd
