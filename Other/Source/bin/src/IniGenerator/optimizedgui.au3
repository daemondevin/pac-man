#include <ButtonConstants.au3>
#include <ComboConstants.au3>
#include <EditConstants.au3>
#include <GUIConstantsEx.au3>
#include <GuiStatusBar.au3>
#include <StaticConstants.au3>
#include <TabConstants.au3>
#include <WindowsConstants.au3>
#include <WinAPISysWin.au3>

#Region Configuration
Global Const $APP_TITLE = "PortableApps Compiler INI Generator"
Global Const $APP_WIDTH = 1386
Global Const $APP_HEIGHT = 710

Global Const $ICON_PATH = @ScriptDir & "\assets\"
#EndRegion

#Region Global Variables
Global $g_hMainGUI
Global $g_hImage
Global $g_hStatusBar
Global $g_aControls[100] ; Array to store control IDs for batch processing
Global $g_sCurrentFile = ""
Global $g_bModified = False
#EndRegion

#Region Initialization
_GDIPlus_Startup()

_CreateMainGUI()
_InitializeStatusBar()

GUISetState(@SW_SHOW, $g_hMainGUI)
#EndRegion

#Region Main Loop
While 1
    $nMsg = GUIGetMsg()
    Switch $nMsg
        Case $GUI_EVENT_CLOSE
            _CleanupAndExit()
        
        ; Only handle controls that actually need handling
        Case $GUI_EVENT_PRIMARYDOWN, $GUI_EVENT_PRIMARYUP
            ; Handle only when needed
            
        Case Else
            ; Check if it's a control that needs handling
            _HandleControlEvent($nMsg)
    EndSwitch
WEnd
#EndRegion

#Region GUI Creation
Func _CreateMainGUI()
    $g_hMainGUI = GUICreate($APP_TITLE, $APP_WIDTH, $APP_HEIGHT, -1, -1)
    
    ; Set icon if exists
    Local $sIconFile = $ICON_PATH & "Generator.ico"
    If FileExists($sIconFile) Then GUISetIcon($sIconFile)
    
    GUISetFont(10, 400, 0, "Segoe UI")
    
    If $g_hImage Then GUIRegisterMsg($WM_PAINT, "_WM_PAINT")
    
    _CreateMenuBar()
    _CreateMainInterface()
    
    Return $g_hMainGUI
EndFunc

Func _CreateMenuBar()
    ; File Menu
    Local $mFile = GUICtrlCreateMenu("&File")
    Local $mFileNew = GUICtrlCreateMenu("New", $mFile)
    GUICtrlCreateMenuItem("AppInfo.ini", $mFileNew)
    GUICtrlCreateMenuItem("Launcher.ini", $mFileNew)
    GUICtrlCreateMenuItem("Installer.ini", $mFileNew)
    
    Local $mFileOpen = GUICtrlCreateMenu("Open", $mFile)
    GUICtrlCreateMenuItem("AppInfo.ini", $mFileOpen)
    GUICtrlCreateMenuItem("Launcher.ini", $mFileOpen)
    GUICtrlCreateMenuItem("Installer.ini", $mFileOpen)
    
    GUICtrlCreateMenuItem("", $mFile)
    GUICtrlCreateMenuItem("Save", $mFile)
    GUICtrlCreateMenuItem("Save As", $mFile)
    GUICtrlCreateMenuItem("", $mFile)
    GUICtrlCreateMenuItem("Close", $mFile)
    
    ; Edit Menu
    Local $mEdit = GUICtrlCreateMenu("&Edit")
    GUICtrlCreateMenuItem("Undo", $mEdit)
    GUICtrlCreateMenuItem("Redo", $mEdit)
    GUICtrlCreateMenuItem("", $mEdit)
    GUICtrlCreateMenuItem("Settings", $mEdit)
    
    ; View Menu
    Local $mView = GUICtrlCreateMenu("&View")
    GUICtrlCreateMenuItem("Toggle Dark Mode", $mView)
    
    ; Tools Menu
    Local $mTools = GUICtrlCreateMenu("&Tools")
    GUICtrlCreateMenuItem("Icon Generator", $mTools)
    GUICtrlCreateMenuItem("Create Folder Structure", $mTools)
    
    ; Help Menu
    Local $mHelp = GUICtrlCreateMenu("&Help")
    GUICtrlCreateMenuItem("GitHub", $mHelp)
    GUICtrlCreateMenuItem("Homepage", $mHelp)
    GUICtrlCreateMenuItem("About", $mHelp)
EndFunc

Func _CreateMainInterface()
    ; Header
    Local $sIconFile = $ICON_PATH & "Generator.ico"
    If FileExists($sIconFile) Then
        GUICtrlCreateIcon($sIconFile, -1, 16, 7, 48, 48)
    EndIf
    
    GUICtrlCreateLabel("PortableApps Compiler", 76, 7, 222, 32)
    GUICtrlSetFont(-1, 16, 400, 0, "Segoe UI")
    
    GUICtrlCreateLabel("INI Configuration Generator - Launcher | AppInfo | Installer", 76, 37, 280, 18)
    GUICtrlSetFont(-1, 8, 400, 0, "Segoe UI Semilight")
    GUICtrlSetColor(-1, 0x0A2C2A)
    
    ; Create Tab Control
    Local $hTab = GUICtrlCreateTab(24, 72, 1335, 580)
    
    ; Create Tabs
    _CreateLauncherTab()
    _CreateAppInfoTab()
    _CreateInstallerTab()
    
    GUICtrlCreateTabItem("")
EndFunc

Func _CreateLauncherTab()
    GUICtrlCreateTabItem("Launcher.ini")
    
    ; Launch Section
    _CreateSection("Launch", 270, 106, 1060, 257, "Launch | Activate | Environment")
    
    ; Create input controls directly (AutoIt doesn't support nested array initialization)
    _CreateLabelInput("AppName:", 282, 161, "Should be the same as Name in AppInfo.ini")
    _CreateLabelInput("ProgramExecutable: *", 282, 211, "Path to the executable, relative to App directory")
    _CreateLabelInput("ProgramExecutable64:", 282, 262, "Path to x64 version")
    _CreateLabelInput("CommandLineArguments:", 550, 161, "Default parameters")
    _CreateLabelInput("WorkingDirectory:", 550, 309, "Working directory")
    
    ; Combo boxes
    _CreateLabelCombo("RunAsAdmin:", 818, 161, "none|try|force|compile-force", "Administrative privilege requirements")
    _CreateLabelCombo("MinOS:", 550, 211, "|2000|XP|2003|Vista|2008|7|2008R2|8|2012|8.1|2012R2|10|2016|2019|2022|11", "Minimum required OS")
    _CreateLabelCombo("MaxOS:", 550, 262, "|2000|XP|2003|Vista|2008|7|2008R2|8|2012|8.1|2012R2|10|2016|2019|2022|11", "Maximum supported OS")
    _CreateLabelCombo("DirectoryMoveOK:", 818, 211, "warn|yes|no", "Can this program change directories?")
    _CreateLabelCombo("SupportsUNC:", 818, 262, "warn|yes|no", "Supports being run from UNC")
    
    ; Checkboxes
    GUICtrlCreateCheckbox("SinglePortableAppInstance", 1090, 174, 180, 20)
    GUICtrlSetTip(-1, "Allow only one portable instance of the program")
    GUICtrlCreateCheckbox("SingleAppInstance", 1090, 196, 180, 20)
    GUICtrlSetTip(-1, "Allow only one running instance")
    GUICtrlCreateCheckbox("WaitForProgram", 1090, 218, 180, 20)
    GUICtrlSetTip(-1, "Wait for the program to close before cleanup")
    GUICtrlCreateCheckbox("WaitForOtherInstances", 1090, 240, 180, 20)
    GUICtrlSetTip(-1, "Wait for other instances before cleanup")
    GUICtrlCreateCheckbox("NoSpacesInPath", 1090, 262, 180, 20)
    GUICtrlSetTip(-1, "Alert if app can't run from path with spaces")
    GUICtrlCreateCheckbox("HideCommandLineWindow", 1090, 284, 180, 20)
    GUICtrlSetTip(-1, "Hide command prompt window for console apps")
    GUICtrlCreateCheckbox("CleanTemp", 1090, 308, 180, 20)
    GUICtrlSetTip(-1, "Clean the application's TEMP folder")
    GUICtrlCreateCheckbox("LiveMode", 1090, 332, 180, 20)
    GUICtrlSetTip(-1, "Copy app to local drive and run locally")
    
    ; Activate Section
    _CreateActivateSection()
    
    ; Environment Section
    _CreateEnvironmentSection()
EndFunc

Func _CreateAppInfoTab()
    GUICtrlCreateTabItem("AppInfo.ini")
    
    ; Details Section
    _CreateSection("Details", 258, 106, 820, 223)
    
    ; Format Section
    _CreateFormatSection(38, 106)
    
    ; Version Section
    _CreateVersionSection(38, 283)
    
    ; License Section
    _CreateLicenseSection(1086, 106)
EndFunc

Func _CreateInstallerTab()
    GUICtrlCreateTabItem("Installer.ini")
    ; Similar structure to other tabs...
EndFunc
#EndRegion

#Region Helper Functions
Func _CreateSection($sTitle, $iLeft, $iTop, $iWidth, $iHeight, $sSubtitle = "")
    Local $hGroup = GUICtrlCreateGroup("", $iLeft, $iTop, $iWidth, $iHeight, BitOR($GUI_SS_DEFAULT_GROUP, $BS_FLAT))
    GUICtrlSetFont(-1, 10, 800, 0, "Segoe UI Semibold")
    
    Local $iLabelLeft = $iLeft + 44
    Local $iLabelTop = $iTop + 20
    
    GUICtrlCreateLabel("[" & $sTitle & "]" & ($sSubtitle ? " - " & $sSubtitle : ""), $iLabelLeft, $iLabelTop, 360, 25)
    GUICtrlSetFont(-1, 14, 800, 0, "Segoe UI Semibold")
    
    Return $hGroup
EndFunc

Func _CreateLabelInput($sLabel, $iLeft, $iTop, $sTip = "")
    GUICtrlCreateLabel($sLabel, $iLeft, $iTop, 260, 20)
    Local $hInput = GUICtrlCreateInput("", $iLeft, $iTop + 20, 260, 25)
    If $sTip Then GUICtrlSetTip(-1, $sTip)
    Return $hInput
EndFunc

Func _CreateLabelCombo($sLabel, $iLeft, $iTop, $sData, $sTip = "")
    GUICtrlCreateLabel($sLabel, $iLeft, $iTop, 260, 20)
    Local $hCombo = GUICtrlCreateCombo("", $iLeft, $iTop + 20, 260, 25)
    GUICtrlSetData(-1, $sData)
    If $sTip Then GUICtrlSetTip(-1, $sTip)
    Return $hCombo
EndFunc

Func _CreateActivateSection()
    _CreateSection("Activate", 270, 370, 580, 265)
    
    ; Runtime combos
    _CreateLabelCombo("Java Runtime Environment", 282, 432, "find|require|none", "Add support for Java Runtime")
    _CreateLabelCombo("Java Development Kit", 282, 480, "find|require|none", "Add support for Java Development Kit")
    _CreateLabelCombo(".NET Developer Platform", 282, 528, "find|require|none", "Add support for .NET platform")
    _CreateLabelCombo("VC++ Runtime Environment", 282, 576, "find|require|none", "Add support for VC++ Runtime")
    
    ; Feature checkboxes - Column 1
    GUICtrlCreateCheckbox("Registry", 586, 427, 140, 20)
    GUICtrlSetTip(-1, "Allow manipulation of Windows Registry")
    GUICtrlCreateCheckbox("RegRedirection", 586, 452, 140, 20)
    GUICtrlSetTip(-1, "Enable x64 registry redirection")
    GUICtrlCreateCheckbox("RegCopyKeys", 586, 477, 140, 20)
    GUICtrlSetTip(-1, "Copy registry keys to special hive")
    GUICtrlCreateCheckbox("FileRedirection", 586, 500, 140, 20)
    GUICtrlSetTip(-1, "Enable file system redirection")
    GUICtrlCreateCheckbox("ExecAsUser", 586, 524, 140, 20)
    GUICtrlSetTip(-1, "Execute as normal user with elevated launcher")
    GUICtrlCreateCheckbox("Services", 586, 548, 140, 20)
    GUICtrlSetTip(-1, "Manage Windows Services")
    GUICtrlCreateCheckbox("RegDLLs", 586, 572, 140, 20)
    GUICtrlSetTip(-1, "Handle DLL file registration")
    GUICtrlCreateCheckbox("Tasks", 586, 596, 140, 20)
    GUICtrlSetTip(-1, "Remove Windows Tasks")
    
    ; Feature checkboxes - Column 2
    GUICtrlCreateCheckbox("XML", 738, 427, 100, 20)
    GUICtrlSetTip(-1, "Manipulate XML files")
    GUICtrlCreateCheckbox("Ghostscript", 738, 451, 100, 20)
    GUICtrlSetTip(-1, "Ghostscript support")
    GUICtrlCreateCheckbox("Firewall", 738, 475, 100, 20)
    GUICtrlSetTip(-1, "Manipulate Windows Firewall")
    GUICtrlCreateCheckbox("Symlinks", 738, 499, 100, 20)
    GUICtrlSetTip(-1, "Manage symbolic links and junctions")
    GUICtrlCreateCheckbox("Drivers", 738, 523, 100, 20)
    GUICtrlSetTip(-1, "Install/uninstall device drivers")
    GUICtrlCreateCheckbox("Associations", 738, 547, 100, 20)
    GUICtrlSetTip(-1, "File associations and context menus")
    GUICtrlCreateCheckbox("Fonts", 738, 571, 100, 20)
    GUICtrlSetTip(-1, "Install/uninstall fonts")
    GUICtrlCreateCheckbox("Hosts", 738, 595, 100, 20)
    GUICtrlSetTip(-1, "Manipulate Windows hosts file")
EndFunc

Func _CreateEnvironmentSection()
    _CreateSection("Environment", 864, 370, 465, 265)
    
    Local $hEdit = GUICtrlCreateEdit("", 872, 432, 449, 193)
    GUICtrlSetData(-1, "; PATH=%PATH%;%PAL:AppDir%\AppName" & @CRLF & "; APPNAME_HOME=%PAL:DataDir%\settings")
    
    Return $hEdit
EndFunc

Func _CreateFormatSection($iLeft, $iTop)
    _CreateSection("Format", $iLeft, $iTop, 212, 177)
    
    GUICtrlCreateLabel("Type", $iLeft + 12, $iTop + 55, 188, 20)
    Local $hType = GUICtrlCreateInput("PortableApps.comFormat", $iLeft + 12, $iTop + 75, 188, 25, BitOR($GUI_SS_DEFAULT_INPUT, $ES_READONLY))
    
    GUICtrlCreateLabel("Version", $iLeft + 12, $iTop + 105, 188, 20)
    Local $hVer = GUICtrlCreateInput("3.9", $iLeft + 12, $iTop + 127, 188, 25)
    
    Return $hType
EndFunc

Func _CreateVersionSection($iLeft, $iTop)
    _CreateSection("Version", $iLeft, $iTop, 212, 191)
    
    _CreateLabelInput("Package Version", $iLeft + 12, $iTop + 55, "Must be in 1.2.3.4 format")
    _CreateLabelInput("Display Version", $iLeft + 12, $iTop + 105, "User-friendly version")
EndFunc

Func _CreateLicenseSection($iLeft, $iTop)
    _CreateSection("License", $iLeft, $iTop, 240, 223)
    
    GUICtrlCreateCheckbox("EULA", $iLeft + 12, $iTop + 58, 204, 20)
    GUICtrlSetTip(-1, "End User License Agreement required")
    GUICtrlCreateCheckbox("Shareable", $iLeft + 12, $iTop + 83, 204, 20)
    GUICtrlSetTip(-1, "Application is shareable")
    GUICtrlCreateCheckbox("Open Source", $iLeft + 12, $iTop + 108, 204, 20)
    GUICtrlSetTip(-1, "Application is open source")
    GUICtrlCreateCheckbox("Freeware", $iLeft + 12, $iTop + 133, 204, 20)
    GUICtrlSetTip(-1, "Application is freeware")
    GUICtrlCreateCheckbox("Commercial Use", $iLeft + 12, $iTop + 158, 204, 20)
    GUICtrlSetTip(-1, "Commercial use allowed")
EndFunc
#EndRegion

#Region Status Bar
Func _InitializeStatusBar()
    $g_hStatusBar = _GUICtrlStatusBar_Create($g_hMainGUI)
    Local $aParts[3] = [300, 400, -1]
    _GUICtrlStatusBar_SetParts($g_hStatusBar, $aParts)
    _GUICtrlStatusBar_SetText($g_hStatusBar, "Ready", 0)
    _GUICtrlStatusBar_SetText($g_hStatusBar, "No file loaded", 1)
EndFunc

Func _UpdateStatus($sText, $iPart = 0)
    _GUICtrlStatusBar_SetText($g_hStatusBar, $sText, $iPart)
EndFunc
#EndRegion

#Region Event Handlers
Func _HandleControlEvent($nCtrlID)
    ; Only process events for controls that need it
    ; This replaces the massive switch statement
    If $nCtrlID > 0 Then
        $g_bModified = True
        _UpdateStatus("Modified", 1)
    EndIf
EndFunc

Func _WM_PAINT($hWnd, $msg, $wParam, $lParam)
    If Not $g_hImage Then Return $GUI_RUNDEFMSG
    
    Local $hDC = _WinAPI_GetDC($hWnd)
    Local $hGraphics = _GDIPlus_GraphicsCreateFromHDC($hDC)
    
    Local $iWidth = _WinAPI_GetClientWidth($hWnd)
    Local $iHeight = _WinAPI_GetClientHeight($hWnd)
    
    _GDIPlus_GraphicsDrawImageRect($hGraphics, $g_hImage, 0, 0, $iWidth, $iHeight)
    
    _GDIPlus_GraphicsDispose($hGraphics)
    _WinAPI_ReleaseDC($hWnd, $hDC)
    
    Return $GUI_RUNDEFMSG
EndFunc
#EndRegion

#Region Cleanup
Func _CleanupAndExit()
    If $g_bModified Then
        Local $iResponse = MsgBox(3, $APP_TITLE, "Save changes before exiting?")
        If $iResponse = 6 Then ; Yes
            ; Save logic here
        ElseIf $iResponse = 2 Then ; Cancel
            Return
        EndIf
    EndIf
    
    Exit
EndFunc
#EndRegion