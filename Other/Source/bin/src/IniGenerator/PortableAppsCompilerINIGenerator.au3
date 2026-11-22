#include <ButtonConstants.au3>
#include <ComboConstants.au3>
#include <EditConstants.au3>
#include <GUIConstantsEx.au3>
#include <GuiStatusBar.au3>
#include <StaticConstants.au3>
#include <TabConstants.au3>
#include <WindowsConstants.au3>
#include <GDIPlus.au3>
#include <WinAPISysWin.au3>

#Region Configuration
Global Const $APP_TITLE = "PortableApps Compiler INI Generator"
Global Const $APP_WIDTH = 1386
Global Const $APP_HEIGHT = 710

; Use @ScriptDir for relative paths instead of hard-coded paths
Global Const $ICON_PATH = @ScriptDir & "\Icons\"
Global Const $BG_IMAGE = @ScriptDir & "\background.png"
#EndRegion

#Region Global Variables
Global $g_hMainGUI
Global $g_hImage
Global $g_hStatusBar
Global $g_aControls[100] ; Array to store control IDs for batch processing
Global $g_sCurrentFile = ""
Global $g_bModified = False

; Control ID storage for GUI updates
Global $g_aLauncherControls[50][3] ; [Index][0]=ControlID, [1]=Section, [2]=Key
Global $g_aAppInfoControls[50][3]
Global $g_aInstallerControls[50][3]
Global $g_iLauncherCount = 0
Global $g_iAppInfoCount = 0
Global $g_iInstallerCount = 0

; Current INI data structure
Global $g_aIniData[0][3] ; [Index][0]=Section, [1]=Key, [2]=Value
#EndRegion

#Region Initialization
_GDIPlus_Startup()
If FileExists($BG_IMAGE) Then
    $g_hImage = _GDIPlus_ImageLoadFromFile($BG_IMAGE)
EndIf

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
    
    ; Create input controls and register them for INI mapping
    _RegisterControl(_CreateLabelInput("AppName:", 282, 161, "Should be the same as Name in AppInfo.ini"), _
                    "Launch", "AppName", "Input")
    _RegisterControl(_CreateLabelInput("ProgramExecutable: *", 282, 211, "Path to the executable, relative to App directory"), _
                    "Launch", "ProgramExecutable", "Input")
    _RegisterControl(_CreateLabelInput("ProgramExecutable64:", 282, 262, "Path to x64 version"), _
                    "Launch", "ProgramExecutable64", "Input")
    _RegisterControl(_CreateLabelInput("ProgramExecutableWhenParameters:", 282, 309, "Executable when parameters passed"), _
                    "Launch", "ProgramExecutableWhenParameters", "Input")
    _RegisterControl(_CreateLabelInput("CommandLineArguments:", 550, 161, "Default parameters"), _
                    "Launch", "CommandLineArguments", "Input")
    _RegisterControl(_CreateLabelInput("WorkingDirectory:", 550, 309, "Working directory"), _
                    "Launch", "WorkingDirectory", "Input")
    
    ; Combo boxes
    _RegisterControl(_CreateLabelCombo("RunAsAdmin:", 818, 161, "none|try|force|compile-force", "Administrative privilege requirements"), _
                    "Launch", "RunAsAdmin", "Combo")
    _RegisterControl(_CreateLabelCombo("MinOS:", 550, 211, "|2000|XP|2003|Vista|2008|7|2008R2|8|2012|8.1|2012R2|10|2016|2019|2022|11", "Minimum required OS"), _
                    "Launch", "MinOS", "Combo")
    _RegisterControl(_CreateLabelCombo("MaxOS:", 550, 262, "|2000|XP|2003|Vista|2008|7|2008R2|8|2012|8.1|2012R2|10|2016|2019|2022|11", "Maximum supported OS"), _
                    "Launch", "MaxOS", "Combo")
    _RegisterControl(_CreateLabelCombo("DirectoryMoveOK:", 818, 211, "warn|yes|no", "Can this program change directories?"), _
                    "Launch", "DirectoryMoveOK", "Combo")
    _RegisterControl(_CreateLabelCombo("SupportsUNC:", 818, 262, "warn|yes|no", "Supports being run from UNC"), _
                    "Launch", "SupportsUNC", "Combo")
    
    ; Checkboxes
    Local $hCheck
    $hCheck = GUICtrlCreateCheckbox("SinglePortableAppInstance", 1090, 174, 180, 20)
    GUICtrlSetTip(-1, "Allow only one portable instance of the program")
    _RegisterControl($hCheck, "Launch", "SinglePortableAppInstance", "Checkbox")
    
    $hCheck = GUICtrlCreateCheckbox("SingleAppInstance", 1090, 196, 180, 20)
    GUICtrlSetTip(-1, "Allow only one running instance")
    _RegisterControl($hCheck, "Launch", "SingleAppInstance", "Checkbox")
    
    $hCheck = GUICtrlCreateCheckbox("WaitForProgram", 1090, 218, 180, 20)
    GUICtrlSetTip(-1, "Wait for the program to close before cleanup")
    _RegisterControl($hCheck, "Launch", "WaitForProgram", "Checkbox")
    
    $hCheck = GUICtrlCreateCheckbox("WaitForOtherInstances", 1090, 240, 180, 20)
    GUICtrlSetTip(-1, "Wait for other instances before cleanup")
    _RegisterControl($hCheck, "Launch", "WaitForOtherInstances", "Checkbox")
    
    $hCheck = GUICtrlCreateCheckbox("NoSpacesInPath", 1090, 262, 180, 20)
    GUICtrlSetTip(-1, "Alert if app can't run from path with spaces")
    _RegisterControl($hCheck, "Launch", "NoSpacesInPath", "Checkbox")
    
    $hCheck = GUICtrlCreateCheckbox("HideCommandLineWindow", 1090, 284, 180, 20)
    GUICtrlSetTip(-1, "Hide command prompt window for console apps")
    _RegisterControl($hCheck, "Launch", "HideCommandLineWindow", "Checkbox")
    
    $hCheck = GUICtrlCreateCheckbox("CleanTemp", 1090, 308, 180, 20)
    GUICtrlSetTip(-1, "Clean the application's TEMP folder")
    _RegisterControl($hCheck, "Launch", "CleanTemp", "Checkbox")
    
    $hCheck = GUICtrlCreateCheckbox("LiveMode", 1090, 332, 180, 20)
    GUICtrlSetTip(-1, "Copy app to local drive and run locally")
    _RegisterControl($hCheck, "Launch", "LiveMode", "Checkbox")
    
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

; Registers a control for INI mapping
Func _RegisterControl($hControl, $sSection, $sKey, $sType)
    ReDim $g_aLauncherControls[$g_iLauncherCount + 1][4]
    $g_aLauncherControls[$g_iLauncherCount][0] = $hControl
    $g_aLauncherControls[$g_iLauncherCount][1] = $sSection
    $g_aLauncherControls[$g_iLauncherCount][2] = $sKey
    $g_aLauncherControls[$g_iLauncherCount][3] = $sType
    $g_iLauncherCount += 1
EndFunc

; Returns control mapping for Launcher tab
Func _GetLauncherControlMapping()
    Return $g_aLauncherControls
EndFunc

; Returns control mapping for AppInfo tab
Func _GetAppInfoControlMapping()
    Return $g_aAppInfoControls
EndFunc

; Returns control mapping for Installer tab
Func _GetInstallerControlMapping()
    Return $g_aInstallerControls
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
    If $nCtrlID > 0 Then
        $g_bModified = True
        _UpdateStatus("Modified", 1)
        
        ; Update in-memory INI data when control changes
        _UpdateIniDataFromControl($nCtrlID)
    EndIf
EndFunc

; Updates INI data when a control value changes
Func _UpdateIniDataFromControl($hControl)
    ; Search through all control mappings
    For $i = 0 To $g_iLauncherCount - 1
        If $g_aLauncherControls[$i][0] = $hControl Then
            Local $sValue = _GetControlValue($hControl, $g_aLauncherControls[$i][3])
            _UpdateIniData($g_aLauncherControls[$i][1], $g_aLauncherControls[$i][2], $sValue)
            Return
        EndIf
    Next
    
    ; Check AppInfo controls
    For $i = 0 To $g_iAppInfoCount - 1
        If $g_aAppInfoControls[$i][0] = $hControl Then
            Local $sValue = _GetControlValue($hControl, $g_aAppInfoControls[$i][3])
            _UpdateIniData($g_aAppInfoControls[$i][1], $g_aAppInfoControls[$i][2], $sValue)
            Return
        EndIf
    Next
    
    ; Check Installer controls
    For $i = 0 To $g_iInstallerCount - 1
        If $g_aInstallerControls[$i][0] = $hControl Then
            Local $sValue = _GetControlValue($hControl, $g_aInstallerControls[$i][3])
            _UpdateIniData($g_aInstallerControls[$i][1], $g_aInstallerControls[$i][2], $sValue)
            Return
        EndIf
    Next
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

#Region INI Import/Export Functions

; Imports an INI file and populates the GUI with its contents
; Parameters:
;   $sFilePath - Full path to the INI file to import
;   $sIniType - Type of INI: "Launcher", "AppInfo", or "Installer"
; Returns:
;   True on success, False on failure
Func _ImportIniToGUI($sFilePath, $sIniType = "")
    If Not FileExists($sFilePath) Then
        _UpdateStatus("Error: File not found - " & $sFilePath, 0)
        Return SetError(1, 0, False)
    EndIf
    
    ; Auto-detect INI type if not specified
    If $sIniType = "" Then
        $sIniType = _DetectIniType($sFilePath)
    EndIf
    
    _UpdateStatus("Importing " & $sIniType & " INI...", 0)
    
    ; Read entire INI structure
    Local $aIniData = _ReadEntireIni($sFilePath)
    If @error Then
        _UpdateStatus("Error: Failed to read INI file", 0)
        Return SetError(2, 0, False)
    EndIf
    
    ; Store globally
    $g_aIniData = $aIniData
    $g_sCurrentFile = $sFilePath
    
    ; Populate GUI based on INI type
    Switch $sIniType
        Case "Launcher"
            _PopulateLauncherGUI($aIniData)
        Case "AppInfo"
            _PopulateAppInfoGUI($aIniData)
        Case "Installer"
            _PopulateInstallerGUI($aIniData)
        Case Else
            _UpdateStatus("Error: Unknown INI type", 0)
            Return SetError(3, 0, False)
    EndSwitch
    
    $g_bModified = False
    _UpdateStatus("Imported: " & $sFilePath, 0)
    _UpdateStatus("File: " & $sFilePath, 1)
    
    Return True
EndFunc

; Reads entire INI file into a 2D array
; Returns: Array[n][3] where [0]=Section, [1]=Key, [2]=Value
Func _ReadEntireIni($sFilePath)
    Local $aResult[0][3]
    Local $hFile = FileOpen($sFilePath, 0)
    If $hFile = -1 Then Return SetError(1, 0, $aResult)
    
    Local $sCurrentSection = ""
    
    While 1
        Local $sLine = FileReadLine($hFile)
        If @error Then ExitLoop
        
        $sLine = StringStripWS($sLine, 3) ; Trim whitespace
        
        ; Skip empty lines and comments
        If $sLine = "" Or StringLeft($sLine, 1) = ";" Then ContinueLoop
        
        ; Check for section header
        Local $aSection = StringRegExp($sLine, "^\[([^\]]+)\]$", 1)
        If Not @error And IsArray($aSection) Then
            $sCurrentSection = $aSection[0]
            ContinueLoop
        EndIf
        
        ; Parse key=value pairs
        Local $aKeyValue = StringRegExp($sLine, "^([^=]+)=(.*)$", 1)
        If Not @error And IsArray($aKeyValue) And UBound($aKeyValue) >= 2 Then
            ReDim $aResult[UBound($aResult) + 1][3]
            $aResult[UBound($aResult) - 1][0] = $sCurrentSection
            $aResult[UBound($aResult) - 1][1] = StringStripWS($aKeyValue[0], 3)
            $aResult[UBound($aResult) - 1][2] = StringStripWS($aKeyValue[1], 3)
        EndIf
    WEnd
    
    FileClose($hFile)
    Return $aResult
EndFunc

; Detects INI type based on filename or content
Func _DetectIniType($sFilePath)
    Local $sFileName = StringLower(StringRegExpReplace($sFilePath, "^.*\\", ""))
    
    If StringInStr($sFileName, "launcher") Then Return "Launcher"
    If StringInStr($sFileName, "appinfo") Then Return "AppInfo"
    If StringInStr($sFileName, "installer") Then Return "Installer"
    
    ; Check content for type hints
    Local $sContent = FileRead($sFilePath)
    If StringInStr($sContent, "[Launch]") Or StringInStr($sContent, "[Activate]") Then Return "Launcher"
    If StringInStr($sContent, "[Details]") And StringInStr($sContent, "[Version]") Then Return "AppInfo"
    
    Return "Launcher" ; Default
EndFunc

; Populates Launcher tab with INI data
Func _PopulateLauncherGUI($aIniData)
    ; Map of INI keys to control IDs (these would be stored when controls are created)
    Local $aMapping = _GetLauncherControlMapping()
    
    For $i = 0 To UBound($aIniData) - 1
        Local $sSection = $aIniData[$i][0]
        Local $sKey = $aIniData[$i][1]
        Local $sValue = $aIniData[$i][2]
        
        ; Find matching control and update it
        For $j = 0 To UBound($aMapping) - 1
            If $aMapping[$j][1] = $sSection And $aMapping[$j][2] = $sKey Then
                _SetControlValue($aMapping[$j][0], $sValue, $aMapping[$j][3])
                ExitLoop
            EndIf
        Next
    Next
EndFunc

; Populates AppInfo tab with INI data
Func _PopulateAppInfoGUI($aIniData)
    Local $aMapping = _GetAppInfoControlMapping()
    
    For $i = 0 To UBound($aIniData) - 1
        Local $sSection = $aIniData[$i][0]
        Local $sKey = $aIniData[$i][1]
        Local $sValue = $aIniData[$i][2]
        
        For $j = 0 To UBound($aMapping) - 1
            If $aMapping[$j][1] = $sSection And $aMapping[$j][2] = $sKey Then
                _SetControlValue($aMapping[$j][0], $sValue, $aMapping[$j][3])
                ExitLoop
            EndIf
        Next
    Next
EndFunc

; Populates Installer tab with INI data
Func _PopulateInstallerGUI($aIniData)
    Local $aMapping = _GetInstallerControlMapping()
    
    For $i = 0 To UBound($aIniData) - 1
        Local $sSection = $aIniData[$i][0]
        Local $sKey = $aIniData[$i][1]
        Local $sValue = $aIniData[$i][2]
        
        For $j = 0 To UBound($aMapping) - 1
            If $aMapping[$j][1] = $sSection And $aMapping[$j][2] = $sKey Then
                _SetControlValue($aMapping[$j][0], $sValue, $aMapping[$j][3])
                ExitLoop
            EndIf
        Next
    Next
EndFunc

; Sets a control's value based on its type
Func _SetControlValue($hControl, $sValue, $sControlType)
    Switch $sControlType
        Case "Input", "Edit"
            GUICtrlSetData($hControl, $sValue)
        Case "Combo"
            GUICtrlSetData($hControl, $sValue)
        Case "Checkbox"
            ; Handle various boolean representations
            Local $bChecked = False
            Switch StringLower($sValue)
                Case "true", "1", "yes", "on", "enabled"
                    $bChecked = True
            EndSwitch
            GUICtrlSetState($hControl, $bChecked ? $GUI_CHECKED : $GUI_UNCHECKED)
    EndSwitch
EndFunc

; Exports current GUI values to INI file
Func _ExportGUIToIni($sFilePath, $sIniType)
    Local $aMapping
    
    Switch $sIniType
        Case "Launcher"
            $aMapping = _GetLauncherControlMapping()
        Case "AppInfo"
            $aMapping = _GetAppInfoControlMapping()
        Case "Installer"
            $aMapping = _GetInstallerControlMapping()
        Case Else
            Return SetError(1, 0, False)
    EndSwitch
    
    ; Build INI content
    Local $sContent = ""
    Local $sCurrentSection = ""
    
    For $i = 0 To UBound($aMapping) - 1
        Local $hControl = $aMapping[$i][0]
        Local $sSection = $aMapping[$i][1]
        Local $sKey = $aMapping[$i][2]
        Local $sType = $aMapping[$i][3]
        
        ; Add section header if changed
        If $sSection <> $sCurrentSection Then
            If $sCurrentSection <> "" Then $sContent &= @CRLF
            $sContent &= "[" & $sSection & "]" & @CRLF
            $sCurrentSection = $sSection
        EndIf
        
        ; Get control value
        Local $sValue = _GetControlValue($hControl, $sType)
        
        ; Only write non-empty values
        If $sValue <> "" Then
            $sContent &= $sKey & "=" & $sValue & @CRLF
        EndIf
    Next
    
    ; Write to file
    Local $hFile = FileOpen($sFilePath, 2) ; Overwrite
    If $hFile = -1 Then Return SetError(2, 0, False)
    
    FileWrite($hFile, $sContent)
    FileClose($hFile)
    
    $g_sCurrentFile = $sFilePath
    $g_bModified = False
    _UpdateStatus("Exported: " & $sFilePath, 0)
    
    Return True
EndFunc

; Gets a control's current value based on its type
Func _GetControlValue($hControl, $sType)
    Switch $sType
        Case "Input", "Edit", "Combo"
            Return GUICtrlRead($hControl)
        Case "Checkbox"
            Local $iState = GUICtrlRead($hControl)
            Return ($iState = $GUI_CHECKED) ? "true" : "false"
    EndSwitch
    Return ""
EndFunc

; Updates INI data in memory (before exporting)
Func _UpdateIniData($sSection, $sKey, $sValue)
    ; Check if key exists
    For $i = 0 To UBound($g_aIniData) - 1
        If $g_aIniData[$i][0] = $sSection And $g_aIniData[$i][1] = $sKey Then
            $g_aIniData[$i][2] = $sValue
            $g_bModified = True
            Return True
        EndIf
    Next
    
    ; Add new entry
    ReDim $g_aIniData[UBound($g_aIniData) + 1][3]
    $g_aIniData[UBound($g_aIniData) - 1][0] = $sSection
    $g_aIniData[UBound($g_aIniData) - 1][1] = $sKey
    $g_aIniData[UBound($g_aIniData) - 1][2] = $sValue
    $g_bModified = True
    
    Return True
EndFunc

; Gets value from INI data in memory
Func _GetIniDataValue($sSection, $sKey, $sDefault = "")
    For $i = 0 To UBound($g_aIniData) - 1
        If $g_aIniData[$i][0] = $sSection And $g_aIniData[$i][1] = $sKey Then
            Return $g_aIniData[$i][2]
        EndIf
    Next
    Return $sDefault
EndFunc

#EndRegion
; Renames a section in an INI file
; Parameters:
;   $sFilePath - Full path to the INI file
;   $sOldSection - Current section name (without brackets)
;   $sNewSection - New section name (without brackets)
; Returns:
;   True on success, False on failure
;   @error = 1: File doesn't exist
;   @error = 2: Old section not found
;   @error = 3: New section already exists
;   @error = 4: File read error
;   @error = 5: File write error
Func _IniRenameSectionName($sFilePath, $sOldSection, $sNewSection)
    ; Validate file exists
    If Not FileExists($sFilePath) Then
        Return SetError(1, 0, False)
    EndIf
    
    ; Strip any brackets if user included them
    $sOldSection = StringRegExpReplace($sOldSection, "^\[|\]$", "")
    $sNewSection = StringRegExpReplace($sNewSection, "^\[|\]$", "")
    
    ; Validate section names
    If StringStripWS($sOldSection, 3) = "" Or StringStripWS($sNewSection, 3) = "" Then
        Return SetError(2, 0, False)
    EndIf
    
    ; Read entire file
    Local $hFile = FileOpen($sFilePath, 0)
    If $hFile = -1 Then Return SetError(4, 0, False)
    
    Local $sContent = FileRead($hFile)
    FileClose($hFile)
    
    If @error Then Return SetError(4, 0, False)
    
    ; Check if old section exists
    If Not StringInStr($sContent, "[" & $sOldSection & "]") Then
        Return SetError(2, 0, False)
    EndIf
    
    ; Check if new section already exists
    If StringInStr($sContent, "[" & $sNewSection & "]") Then
        Return SetError(3, 0, False)
    EndIf
    
    ; Replace the section name (case-insensitive)
    Local $sPattern = "(?i)^\[" & StringRegExpReplace($sOldSection, "([\[\](){}.*+?\\^$|])", "\\$1") & "\]"
    $sContent = StringRegExpReplace($sContent, $sPattern, "[" & $sNewSection & "]")
    
    ; Write back to file
    $hFile = FileOpen($sFilePath, 2) ; Overwrite mode
    If $hFile = -1 Then Return SetError(5, 0, False)
    
    FileWrite($hFile, $sContent)
    Local $iWriteError = @error
    FileClose($hFile)
    
    If $iWriteError Then Return SetError(5, 0, False)
    
    Return True
EndFunc

; Renames a section with backup creation
; Parameters:
;   $sFilePath - Full path to the INI file
;   $sOldSection - Current section name
;   $sNewSection - New section name
;   $bCreateBackup - Create .bak file before modifying (default: True)
; Returns:
;   True on success, False on failure
Func _IniRenameSectionNameSafe($sFilePath, $sOldSection, $sNewSection, $bCreateBackup = True)
    If Not FileExists($sFilePath) Then
        Return SetError(1, 0, False)
    EndIf
    
    ; Create backup if requested
    If $bCreateBackup Then
        Local $sBackupPath = $sFilePath & ".bak"
        If Not FileCopy($sFilePath, $sBackupPath, 1) Then
            Return SetError(6, 0, False)
        EndIf
    EndIf
    
    ; Attempt the rename
    Local $bResult = _IniRenameSectionName($sFilePath, $sOldSection, $sNewSection)
    
    ; If it failed and we have a backup, restore it
    If Not $bResult And $bCreateBackup Then
        Local $sBackupPath = $sFilePath & ".bak"
        If FileExists($sBackupPath) Then
            FileCopy($sBackupPath, $sFilePath, 1)
        EndIf
    EndIf
    
    Return SetError(@error, @extended, $bResult)
EndFunc

; Gets all section names from an INI file
; Parameters:
;   $sFilePath - Full path to the INI file
; Returns:
;   Array of section names (without brackets) on success
;   Empty array on failure
Func _IniGetSectionNames($sFilePath)
    Local $aSections[0]
    
    If Not FileExists($sFilePath) Then Return $aSections
    
    Local $hFile = FileOpen($sFilePath, 0)
    If $hFile = -1 Then Return $aSections
    
    While 1
        Local $sLine = FileReadLine($hFile)
        If @error Then ExitLoop
        
        ; Match section headers [SectionName]
        Local $aMatch = StringRegExp($sLine, "^\s*\[([^\]]+)\]", 1)
        If Not @error And IsArray($aMatch) Then
            ReDim $aSections[UBound($aSections) + 1]
            $aSections[UBound($aSections) - 1] = $aMatch[0]
        EndIf
    WEnd
    
    FileClose($hFile)
    Return $aSections
EndFunc

; Example usage function
Func _Example_IniRenameSection()
    ; Create a test INI file
    Local $sTestFile = @ScriptDir & "\test.ini"
    
    Local $sContent = "[OldSection]" & @CRLF
    $sContent &= "Key1=Value1" & @CRLF
    $sContent &= "Key2=Value2" & @CRLF
    $sContent &= @CRLF
    $sContent &= "[AnotherSection]" & @CRLF
    $sContent &= "Key3=Value3" & @CRLF
    
    FileWrite($sTestFile, $sContent)
    
    ; Rename the section
    If _IniRenameSectionNameSafe($sTestFile, "OldSection", "NewSection") Then
        MsgBox(64, "Success", "Section renamed successfully!")
        
        ; Verify the change
        Local $aSections = _IniGetSectionNames($sTestFile)
        Local $sMsg = "Sections found:" & @CRLF
        For $i = 0 To UBound($aSections) - 1
            $sMsg &= "  - " & $aSections[$i] & @CRLF
        Next
        MsgBox(64, "Sections", $sMsg)
    Else
        Local $sError = "Unknown error"
        Switch @error
            Case 1
                $sError = "File doesn't exist"
            Case 2
                $sError = "Old section not found"
            Case 3
                $sError = "New section already exists"
            Case 4
                $sError = "File read error"
            Case 5
                $sError = "File write error"
            Case 6
                $sError = "Backup creation failed"
        EndSwitch
        MsgBox(16, "Error", "Failed to rename section: " & $sError)
    EndIf
    
    ; Cleanup
    ; FileDelete($sTestFile)
    ; FileDelete($sTestFile & ".bak")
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
    
    If $g_hImage Then _GDIPlus_ImageDispose($g_hImage)
    _GDIPlus_Shutdown()
    Exit
EndFunc
#EndRegion