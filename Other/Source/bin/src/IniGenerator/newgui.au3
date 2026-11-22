; *** Start added by AutoIt3Wrapper ***
#include <ButtonConstants.au3>
#include <ComboConstants.au3>
#include <EditConstants.au3>
#include <GUIConstantsEx.au3>
#include <StaticConstants.au3>
#include <TabConstants.au3>
#include <WindowsConstants.au3>
#include <WindowsStylesConstants.au3>
; *** End added by AutoIt3Wrapper ***

#Region ;**** Directives created by AutoIt3Wrapper_GUI ****
#AutoIt3Wrapper_Icon=assets\Generator.ico
#AutoIt3Wrapper_Outfile=AppInfoINIGenerator.exe
#AutoIt3Wrapper_UseX64=n
#AutoIt3Wrapper_Res_Description=Generate a AppInfo.ini configuration file for a PortableApps.com compliant portable application
#AutoIt3Wrapper_Res_Fileversion=1.0.0.1
#AutoIt3Wrapper_Res_ProductName=AppInfoINIGenerator.exe
#AutoIt3Wrapper_Res_ProductVersion=1.0.0.1
#AutoIt3Wrapper_Res_CompanyName=How Dumb, LLC
#AutoIt3Wrapper_Res_LegalCopyright=Devin Gaul
#AutoIt3Wrapper_Res_Language=1033
#AutoIt3Wrapper_Add_Constants=n
#EndRegion ;**** Directives created by AutoIt3Wrapper_GUI ****

#include "Scrollbars\GUIScrollbars_Ex.au3"

#Region ### START Koda GUI section ### Form=D:\PortableApps\pac-man-master-rewrite\Other\Source\bin\src\IniGenerator\IniGenerator.kxf
$GeneratorGUI = GUICreate("PortableApps Compiler INI Generator", 1307, 662, 348, 207, BitOR($GUI_SS_DEFAULT_GUI,$WS_VSCROLL))
$File = GUICtrlCreateMenu("&File")
$FileNew = GUICtrlCreateMenu("New", $File)
$NewAppInfo = GUICtrlCreateMenuItem("AppInfo.ini"&@TAB&"", $FileNew)
$NewLauncher = GUICtrlCreateMenuItem("Launcher.ini", $FileNew)
$NewInstaller = GUICtrlCreateMenuItem("Installer.ini"&@TAB&"Enter", $FileNew)
$FileOpen = GUICtrlCreateMenu("Open", $File)
$OpenAppInfo = GUICtrlCreateMenuItem("AppInfo.ini"&@TAB&"Shift+Shift", $FileOpen)
$OpenLauncher = GUICtrlCreateMenuItem("Launcher.ini", $FileOpen)
$OpenInstaller = GUICtrlCreateMenuItem("Installer.ini", $FileOpen)
$MenuItem7 = GUICtrlCreateMenuItem("", $File)
$FileSave = GUICtrlCreateMenuItem("Save"&@TAB&"", $File)
$FileSaveAs = GUICtrlCreateMenuItem("Save As"&@TAB&"Num 5", $File)
$tbFileRecent = GUICtrlCreateMenu("Recent files"&@TAB&"Tab", $File)
$MenuItem10 = GUICtrlCreateMenuItem("Item 1"&@TAB&"", $tbFileRecent)
$MenuItem11 = GUICtrlCreateMenuItem("Item 2"&@TAB&"Tab", $tbFileRecent)
$MenuItem9 = GUICtrlCreateMenuItem(""&@TAB&"", $tbFileRecent)
$MenuItem8 = GUICtrlCreateMenuItem("Clear History"&@TAB&"", $tbFileRecent)
$MenuItem6 = GUICtrlCreateMenuItem("", $File)
$FileClose = GUICtrlCreateMenuItem("Close", $File)
$Edit = GUICtrlCreateMenu("&Edit")
$tbEditUndo = GUICtrlCreateMenuItem("Undo"&@TAB&"", $Edit)
$tbEditRedo = GUICtrlCreateMenuItem("Redo"&@TAB&"Ctrl+M", $Edit)
$MenuItem4 = GUICtrlCreateMenuItem("", $Edit)
$tbEditImport = GUICtrlCreateMenuItem("Import Settings"&@TAB&"Shift+Alt+P", $Edit)
$tbEditExport = GUICtrlCreateMenuItem("Export Settings"&@TAB&"Shift", $Edit)
$MenuItem5 = GUICtrlCreateMenuItem("", $Edit)
$tbEditSettings = GUICtrlCreateMenuItem("Settings"&@TAB&"", $Edit)
$tbView = GUICtrlCreateMenu("&View")
$tbViewToggleMode = GUICtrlCreateMenuItem("Toggle Dark Mode", $tbView)
$MenuItem3 = GUICtrlCreateMenuItem("", $tbView)
$tbViewFont = GUICtrlCreateMenu("Font"&@TAB&"BkSp", $tbView)
$tbFontArial = GUICtrlCreateMenuItem("Arial"&@TAB&"", $tbViewFont)
$tbFontConsolas = GUICtrlCreateMenuItem("Consolas"&@TAB&"Ctrl", $tbViewFont)
$tbFontCourierNew = GUICtrlCreateMenuItem("Courier New"&@TAB&"Enter", $tbViewFont)
$tbFontLucidaConsole = GUICtrlCreateMenuItem("Lucida Console"&@TAB&"BkSp", $tbViewFont)
$tbFontMSSansSerif = GUICtrlCreateMenuItem("MS Sans Serif", $tbViewFont)
$tbFontSeogeUI = GUICtrlCreateMenuItem("Seoge UI"&@TAB&"Enter", $tbViewFont)
$tbFontTahoma = GUICtrlCreateMenuItem("Tahoma"&@TAB&"", $tbViewFont)
$tbFontTrebuchetMS = GUICtrlCreateMenuItem("Trebuchet MS"&@TAB&"", $tbViewFont)
$tbFontVerdana = GUICtrlCreateMenuItem("Verdana", $tbViewFont)
$tbViewToolbar = GUICtrlCreateMenu("Toolbar"&@TAB&"", $tbView)
$tbToolbarView = GUICtrlCreateMenuItem("Show"&@TAB&"", $tbViewToolbar)
GUICtrlSetState(-1, $GUI_CHECKED)
$tbToolbarSize = GUICtrlCreateMenu("Size"&@TAB&"", $tbViewToolbar)
$tbSizeSmall = GUICtrlCreateMenuItem("Small", $tbToolbarSize)
$tbSizeMedium = GUICtrlCreateMenuItem("Medium"&@TAB&"", $tbToolbarSize)
GUICtrlSetState(-1, $GUI_CHECKED)
$tbSizeLarge = GUICtrlCreateMenuItem("Large"&@TAB&"Shift", $tbToolbarSize)
$tbTools = GUICtrlCreateMenu("&Tools")
$tbToolsLaunch = GUICtrlCreateMenu("Launch"&@TAB&"", $tbTools)
$tbLaunchCMD = GUICtrlCreateMenuItem("Cmd.exe"&@TAB&"Num 5", $tbToolsLaunch)
$tbLaunchCMDAdmin = GUICtrlCreateMenuItem("Cmd.exe (admin)", $tbToolsLaunch)
$tbLaunchNotepad = GUICtrlCreateMenuItem("Notepad++", $tbToolsLaunch)
$tbLaunchNSIS = GUICtrlCreateMenuItem("NSIS"&@TAB&"", $tbToolsLaunch)
$MenuItem2 = GUICtrlCreateMenuItem("", $tbTools)
$tbToolsIcon = GUICtrlCreateMenuItem("Icon Generator"&@TAB&"", $tbTools)
$tbToolsFolders = GUICtrlCreateMenuItem("Create Folder Structure"&@TAB&"Alt", $tbTools)
$tbToolsNSIS = GUICtrlCreateMenu("PortableApps Compiler"&@TAB&"", $tbTools)
$tbPAppsCompilerDocs = GUICtrlCreateMenuItem("Documentation"&@TAB&"", $tbToolsNSIS)
$tbLauncherGenerator = GUICtrlCreateMenuItem("Launcher Generator"&@TAB&"", $tbToolsNSIS)
$tbHelp = GUICtrlCreateMenu("&Help")
$tbHhelpGitHub = GUICtrlCreateMenuItem("GitHub"&@TAB&"", $tbHelp)
$tbHelpPage = GUICtrlCreateMenuItem("Homepage"&@TAB&"", $tbHelp)
$tbHelpSupport = GUICtrlCreateMenuItem("Support", $tbHelp)
$MenuItem1 = GUICtrlCreateMenuItem("", $tbHelp)
$tbHelpAbout = GUICtrlCreateMenuItem("About"&@TAB&"", $tbHelp)
GUISetIcon("C:\Users\Devin\Documents\Axialis Librarian\Icons\INI Generator\Generator.ico", -1)
GUISetFont(10, 400, 0, "Segoe UI")
$Icon1 = GUICtrlCreateIcon("C:\Users\Devin\Documents\Axialis Librarian\Icons\INI Generator\Generator.ico", -1, 16, -65, 48, 48)
$Tab1 = GUICtrlCreateTab(0, 0, 1303, 836, BitOR($TCS_SCROLLOPPOSITE,$TCS_FLATBUTTONS,$TCS_BUTTONS,$TCS_FIXEDWIDTH,$TCS_FOCUSONBUTTONDOWN))
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI")
$TabLauncher = GUICtrlCreateTabItem("Launcher.ini")
GUICtrlCreateButton("Registry", 10, 78, 200, 32)
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI")
GUICtrlCreateButton("FileWrite", 10, 118, 200, 32)
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI")
GUICtrlCreateButton("FilesMove", 10, 158, 200, 32)
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI")
GUICtrlCreateButton("Language", 10, 198, 200, 32)
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI")
GUICtrlCreateButton("Services", 10, 238, 200, 32)
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI")
GUICtrlCreateButton("Associations", 10, 278, 200, 32)
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI")
GUICtrlCreateButton("Firewall", 10, 318, 200, 32)
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI")
GUICtrlCreateButton("Drivers", 10, 358, 200, 32)
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI")
GUICtrlCreateButton("Tasks", 10, 398, 200, 32)
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI")
GUICtrlCreateButton("DLLs", 10, 438, 200, 32)
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI")
GUICtrlCreateButton("Launch | Activate | Environment", 10, 41, 200, 32, $BS_FLAT)
GUICtrlSetFont(-1, 8, 400, 0, "Segoe UI")
GUICtrlSetColor(-1, 0xFFFFFF)
GUICtrlSetBkColor(-1, 0x2563EB)
GUICtrlSetTip(-1, "Edit the [Launch], [Activate], and [Environment] sections")
$LaunchGroup = GUICtrlCreateGroup("", 222, 34, 1058, 257, BitOR($GUI_SS_DEFAULT_GROUP,$BS_FLAT))
GUICtrlSetFont(-1, 10, 800, 0, "Segoe UI Semibold")
$AppNameLabel = GUICtrlCreateLabel("AppName:", 234, 89, 260, 20)
$AppNameInput = GUICtrlCreateInput("", 234, 109, 260, 25, BitOR($GUI_SS_DEFAULT_INPUT,$WS_BORDER), 0)
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI Semibold")
GUICtrlSetTip(-1, "Should be the same as Name in AppInfo.ini")
GUICtrlSetCursor (-1, 5)
GUICtrlCreateLabel("ProgramExecutable: *", 234, 139, 260, 20)
$ProgramExecutableInput = GUICtrlCreateInput("", 234, 161, 259, 25, BitOR($GUI_SS_DEFAULT_INPUT,$WS_BORDER), 0)
GUICtrlSetTip(-1, "Path to the executable, relative to App directory")
GUICtrlCreateLabel("ProgramExecutable64:", 234, 190, 260, 20)
$ProgramExecutable64Input = GUICtrlCreateInput("", 234, 212, 260, 25, BitOR($GUI_SS_DEFAULT_INPUT,$WS_BORDER), 0)
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI Semibold")
GUICtrlSetTip(-1, "Path to thex64 version of the program executable, relative to the App directory")
GUICtrlCreateLabel("ProgramExecutableWhenParameters:", 234, 237, 260, 20)
$ProgramEXEParametersInput = GUICtrlCreateInput("", 234, 257, 260, 25, BitOR($GUI_SS_DEFAULT_INPUT,$WS_BORDER), 0)
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI Semibold")
GUICtrlSetTip(-1, "The executable to use when command line parameters are passed")
GUICtrlCreateLabel("CommandLineArguments:", 502, 89, 260, 20)
$CMDLineArgsInput = GUICtrlCreateInput("", 502, 109, 260, 25, BitOR($GUI_SS_DEFAULT_INPUT,$WS_BORDER), 0)
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI Semibold")
GUICtrlSetTip(-1, "Default parameters to pass to the application")
GUICtrlCreateLabel("WorkingDirectory:", 502, 237, 260, 20)
$WorkingDirInput = GUICtrlCreateInput("", 502, 257, 260, 25, BitOR($GUI_SS_DEFAULT_INPUT,$WS_BORDER), 0)
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI Semibold")
GUICtrlSetTip(-1, "The working directory for the application")
GUICtrlCreateLabel("RunAsAdmin:", 770, 89, 260, 20)
$RunAsAdminCombo = GUICtrlCreateCombo("", 770, 109, 260, 25, BitOR($GUI_SS_DEFAULT_COMBO,$WS_BORDER))
GUICtrlSetData(-1, "none|try|force|compile-force")
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI Semibold")
GUICtrlSetTip(-1, "Administrative privilege requirements")
GUICtrlCreateLabel("MinOS:", 502, 139, 260, 20)
$MinOSCombo = GUICtrlCreateCombo("", 502, 161, 260, 25, BitOR($GUI_SS_DEFAULT_COMBO,$WS_BORDER))
GUICtrlSetData(-1, "|2000|XP|2003|Vista|2008|7|2008R2|8|2012|8.1|2012R2|10|2016|2019|2022|11")
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI Semibold")
GUICtrlSetTip(-1, "Minimum required operating system")
GUICtrlCreateLabel("MaxOS:", 502, 190, 260, 20)
$MaxOSCombo = GUICtrlCreateCombo("", 502, 212, 260, 25, BitOR($CBS_DROPDOWN,$CBS_AUTOHSCROLL))
GUICtrlSetData(-1, "|2000|XP|2003|Vista|2008|7|2008R2|8|2012|8.1|2012R2|10|2016|2019|2022|11")
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI Semibold")
GUICtrlSetTip(-1, "Maximum supperted operating system")
$CleanTempCheckbox = GUICtrlCreateCheckbox("CleanTemp", 1042, 236, 180, 20)
GUICtrlSetTip(-1, "Clean the application's TEMP folder")
$WaitForProgramCheckbox = GUICtrlCreateCheckbox("WaitForProgram", 1042, 146, 180, 20)
GUICtrlSetTip(-1, "Wait for the program to close before  cleanup")
$WaitForOtherInstancesCheckbox = GUICtrlCreateCheckbox("WaitForOtherInstances", 1042, 168, 180, 20)
GUICtrlSetTip(-1, "Wait for other instances before cleanup")
$SinglePortableAppInstanceCheckbox = GUICtrlCreateCheckbox("SinglePortableAppInstance", 1042, 102, 180, 20)
GUICtrlSetTip(-1, "Allow only one portable instance of the program")
$SingleAppInstanceCheckbox = GUICtrlCreateCheckbox("SingleAppInstance", 1042, 124, 180, 20)
GUICtrlSetTip(-1, "Allow only one running instance")
$HideCommandLineWindowCheckbox = GUICtrlCreateCheckbox("HideCommandLineWindow", 1042, 212, 180, 20)
GUICtrlSetTip(-1, "Hide the command prompt window for console applications")
$NoSpacesInPathCheckbox = GUICtrlCreateCheckbox("NoSpacesInPath", 1042, 190, 180, 20)
GUICtrlSetTip(-1, "Alert the user if this application can't run from a path with spaces in it")
GUICtrlCreateLabel("DirectoryMoveOK:", 770, 139, 260, 20)
$DirMoveOKCombo = GUICtrlCreateCombo("", 770, 161, 260, 25, BitOR($CBS_DROPDOWN,$CBS_AUTOHSCROLL))
GUICtrlSetData(-1, "warn|yes|no")
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI Semibold")
GUICtrlSetTip(-1, "Can this program change directories? If not, warn the user?")
GUICtrlCreateLabel("SupportsUNC:", 770, 190, 260, 20)
$SupportsUNCCombo = GUICtrlCreateCombo("", 770, 212, 260, 25, BitOR($CBS_DROPDOWN,$CBS_AUTOHSCROLL))
GUICtrlSetData(-1, "warn|yes|no")
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI Semibold")
GUICtrlSetTip(-1, "Supports being run from an UNC")
$LaunchSection = GUICtrlCreateLabel("[Launch] Section", 266, 54, 360, 25)
GUICtrlSetFont(-1, 14, 800, 0, "Segoe UI Semibold")
$Icon2 = GUICtrlCreateIcon("C:\Users\Devin\Documents\Axialis Librarian\Icons\INI Generator\Rocket.ico", -0, 232, 51, 32, 32)
$LiveModeCheckbox = GUICtrlCreateCheckbox("LiveMode", 1042, 260, 180, 20)
GUICtrlSetTip(-1, "Copy the portable app to the local hard drive and run it locally")
$LaunchHelpButton = GUICtrlCreateButton("", 1242, 56, 27, 25, BitOR($BS_PUSHBOX,$BS_FLAT,$BS_ICON))
GUICtrlSetImage(-1, "D:\PortableApps\pac-man-master-rewrite\Other\Source\bin\src\IniGenerator\Help.ico", -1, 0)
GUICtrlSetTip(-1, "[Launch] Help")
GUICtrlSetCursor (-1, 4)
GUICtrlCreateGroup("", -99, -99, 1, 1)
$ActivateGroup = GUICtrlCreateGroup("", 222, 298, 580, 265, BitOR($GUI_SS_DEFAULT_GROUP,$BS_FLAT))
GUICtrlSetFont(-1, 10, 800, 0, "Segoe UI Semibold")
$ServicesCheckbox = GUICtrlCreateCheckbox("Services", 538, 476, 140, 20)
GUICtrlSetTip(-1, "Add support for managing Windows Services")
$FileRedirection = GUICtrlCreateCheckbox("FileRedirection", 538, 428, 140, 20)
GUICtrlSetTip(-1, "Enable support for enabling/disabling file system redirection")
$ExecAsUserCheckbox = GUICtrlCreateCheckbox("ExecAsUser", 538, 452, 140, 20)
GUICtrlSetTip(-1, "For applications which need to run as normal user but need the launcher to have elevated privileges")
$RegRedirectionCheckbox = GUICtrlCreateCheckbox("RegRedirection", 538, 380, 140, 20)
GUICtrlSetTip(-1, "Allow for x64 bit registry access by turning on registry redirection ")
$RegCopyKeysCheckbox = GUICtrlCreateCheckbox("RegCopyKeys", 538, 405, 140, 20)
GUICtrlSetTip(-1, "Enable support for copying registry keys to a special hive (HKCU\Software\PortableApps.com)")
$RrgistryCheckbox = GUICtrlCreateCheckbox("Registry", 538, 355, 140, 20)
GUICtrlSetTip(-1, "Allow for manipulation of the Windows Registry")
$Label2 = GUICtrlCreateLabel("[Activate] Section", 266, 318, 360, 25)
GUICtrlSetFont(-1, 14, 800, 0, "Segoe UI Semibold")
$Icon3 = GUICtrlCreateIcon("C:\Users\Devin\Documents\Axialis Librarian\Icons\INI Generator\Switch.ico", -1, 232, 315, 32, 32)
$JavaRuntimeLabel = GUICtrlCreateLabel("Java Runtime Environment", 234, 360, 260, 20)
$JavaRuntimeCombo = GUICtrlCreateCombo("none", 234, 381, 260, 25, BitOR($CBS_DROPDOWN,$CBS_AUTOHSCROLL))
GUICtrlSetData(-1, "find|require|none")
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI Semibold")
GUICtrlSetTip(-1, "Add support for the Java Runtime Environment")
$JDKRuntimeLabel = GUICtrlCreateLabel("Java Development Kit", 234, 408, 260, 20)
$JDKRumtimeCombo = GUICtrlCreateCombo("none", 234, 429, 260, 25, BitOR($CBS_DROPDOWN,$CBS_AUTOHSCROLL))
GUICtrlSetData(-1, "find|require|none")
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI Semibold")
GUICtrlSetTip(-1, "Add support for the Java Development Kit")
$DotNetRuntimeLabel = GUICtrlCreateLabel(".NET Developer Platform", 234, 456, 260, 20)
$DotNetRuntimeCombo = GUICtrlCreateCombo("none", 234, 477, 260, 25, BitOR($CBS_DROPDOWN,$CBS_AUTOHSCROLL))
GUICtrlSetData(-1, "find|require|none")
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI Semibold")
GUICtrlSetTip(-1, "Add support for .NET developer platform")
$VCRuntimeLabel1 = GUICtrlCreateLabel("VC++ Runtime Environment", 234, 504, 260, 20)
$VCRuntimeCombo = GUICtrlCreateCombo("none", 234, 525, 260, 25, BitOR($CBS_DROPDOWN,$CBS_AUTOHSCROLL))
GUICtrlSetData(-1, "find|require|none")
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI Semibold")
GUICtrlSetTip(-1, "Can this program change directories? If not, warn the user?")
$RegDllCheckbox = GUICtrlCreateCheckbox("RegDLLs", 538, 500, 140, 20)
GUICtrlSetTip(-1, "Add support for handling library (DLLs) file registration")
$TasksCheckbox = GUICtrlCreateCheckbox("Tasks", 538, 524, 140, 20)
GUICtrlSetTip(-1, "Add support for removing any Windows Tasks that may be added during the application's runtime")
$XMLCheckbox = GUICtrlCreateCheckbox("XML", 690, 355, 100, 20)
GUICtrlSetTip(-1, "Allow support for minipulating XML files")
$GhostscriptCheckbox = GUICtrlCreateCheckbox("Ghostscript", 690, 379, 100, 20)
GUICtrlSetTip(-1, "Allow support for minipulating XML files")
$FirewallCheckbox = GUICtrlCreateCheckbox("Firewall", 690, 403, 100, 20)
GUICtrlSetTip(-1, "Allow support for minipulating the Windows Firewall")
$SymlinksCheckbox = GUICtrlCreateCheckbox("Symlinks", 690, 427, 100, 20)
GUICtrlSetTip(-1, "Add support for managing symbolic links, junctions, and hard/soft links")
$DriversCheckbox = GUICtrlCreateCheckbox("Drivers", 690, 451, 100, 20)
GUICtrlSetTip(-1, "Add support for (un)installing device drivers")
$AssociationsCheckbox = GUICtrlCreateCheckbox("Associations", 690, 475, 100, 20)
GUICtrlSetTip(-1, "Add support for filetype associations, handling protocols, and context menu entries")
$FontsCheckbox = GUICtrlCreateCheckbox("Fonts", 690, 499, 100, 20)
GUICtrlSetTip(-1, "Add support for (un)installing fonts")
$HostsCheckbox = GUICtrlCreateCheckbox("Hosts", 690, 523, 100, 20)
GUICtrlSetTip(-1, "Add support for minipulating the Windows hosts file (requires admin)")
$ActivateHelpButton = GUICtrlCreateButton("", 762, 320, 27, 25, BitOR($BS_PUSHBOX,$BS_FLAT,$BS_ICON))
GUICtrlSetImage(-1, "D:\PortableApps\pac-man-master-rewrite\Other\Source\bin\src\IniGenerator\Help.ico", -1, 0)
GUICtrlSetTip(-1, "[Activate] Help")
GUICtrlSetCursor (-1, 4)
GUICtrlCreateGroup("", -99, -99, 1, 1)
$EnvironmentGroup = GUICtrlCreateGroup("", 816, 298, 465, 265, BitOR($GUI_SS_DEFAULT_GROUP,$BS_FLAT))
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI")
$Icon4 = GUICtrlCreateIcon("C:\Users\Devin\Documents\Axialis Librarian\Icons\INI Generator\Environment.ico", -1, 826, 315, 32, 32)
$EnvironmentLabel = GUICtrlCreateLabel("[Environment] Section", 860, 318, 200, 25)
GUICtrlSetFont(-1, 14, 800, 0, "Segoe UI Semibold")
$EnvironmentEdit = GUICtrlCreateEdit("", 824, 360, 449, 193, -1, 0)
GUICtrlSetData(-1, StringFormat("; PATH=%PATH%;%PAL:AppDir%\AppName\r\n; APPNAME_HOME=%PAL:DataDir%\settings"))
$EnvironmentHelpButton = GUICtrlCreateButton("", 1240, 320, 27, 25, BitOR($BS_PUSHBOX,$BS_FLAT,$BS_ICON))
GUICtrlSetImage(-1, "D:\PortableApps\pac-man-master-rewrite\Other\Source\bin\src\IniGenerator\Help.ico", -1, 0)
GUICtrlSetTip(-1, "[Environment] Help")
GUICtrlSetCursor (-1, 4)
GUICtrlCreateGroup("", -99, -99, 1, 1)
$ServicesGroup = GUICtrlCreateGroup("", 222, 570, 1058, 257, BitOR($GUI_SS_DEFAULT_GROUP,$BS_FLAT))
GUICtrlSetFont(-1, 10, 800, 0, "Segoe UI Semibold")
$Label1 = GUICtrlCreateLabel("AppName:", 234, 625, 260, 20)
$Input1 = GUICtrlCreateInput("", 234, 645, 260, 25, BitOR($GUI_SS_DEFAULT_INPUT,$WS_BORDER), 0)
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI Semibold")
GUICtrlSetTip(-1, "Should be the same as Name in AppInfo.ini")
GUICtrlSetCursor (-1, 5)
GUICtrlCreateLabel("ProgramExecutable: *", 234, 675, 260, 20)
$Input2 = GUICtrlCreateInput("", 234, 697, 259, 25, BitOR($GUI_SS_DEFAULT_INPUT,$WS_BORDER), 0)
GUICtrlSetTip(-1, "Path to the executable, relative to App directory")
GUICtrlCreateLabel("ProgramExecutable64:", 234, 726, 260, 20)
$Input3 = GUICtrlCreateInput("", 234, 748, 260, 25, BitOR($GUI_SS_DEFAULT_INPUT,$WS_BORDER), 0)
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI Semibold")
GUICtrlSetTip(-1, "Path to thex64 version of the program executable, relative to the App directory")
GUICtrlCreateLabel("ProgramExecutableWhenParameters:", 234, 773, 260, 20)
$Input8 = GUICtrlCreateInput("", 234, 793, 260, 25, BitOR($GUI_SS_DEFAULT_INPUT,$WS_BORDER), 0)
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI Semibold")
GUICtrlSetTip(-1, "The executable to use when command line parameters are passed")
GUICtrlCreateLabel("CommandLineArguments:", 502, 625, 260, 20)
$Input9 = GUICtrlCreateInput("", 502, 645, 260, 25, BitOR($GUI_SS_DEFAULT_INPUT,$WS_BORDER), 0)
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI Semibold")
GUICtrlSetTip(-1, "Default parameters to pass to the application")
GUICtrlCreateLabel("WorkingDirectory:", 502, 773, 260, 20)
$Input10 = GUICtrlCreateInput("", 502, 793, 260, 25, BitOR($GUI_SS_DEFAULT_INPUT,$WS_BORDER), 0)
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI Semibold")
GUICtrlSetTip(-1, "The working directory for the application")
GUICtrlCreateLabel("RunAsAdmin:", 770, 625, 260, 20)
$Combo9 = GUICtrlCreateCombo("", 770, 645, 260, 25, BitOR($GUI_SS_DEFAULT_COMBO,$WS_BORDER))
GUICtrlSetData(-1, "none|try|force|compile-force")
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI Semibold")
GUICtrlSetTip(-1, "Administrative privilege requirements")
GUICtrlCreateLabel("MinOS:", 502, 675, 260, 20)
$Combo10 = GUICtrlCreateCombo("", 502, 697, 260, 25, BitOR($GUI_SS_DEFAULT_COMBO,$WS_BORDER))
GUICtrlSetData(-1, "|2000|XP|2003|Vista|2008|7|2008R2|8|2012|8.1|2012R2|10|2016|2019|2022|11")
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI Semibold")
GUICtrlSetTip(-1, "Minimum required operating system")
GUICtrlCreateLabel("MaxOS:", 502, 726, 260, 20)
$Combo11 = GUICtrlCreateCombo("", 502, 748, 260, 25, BitOR($CBS_DROPDOWN,$CBS_AUTOHSCROLL))
GUICtrlSetData(-1, "|2000|XP|2003|Vista|2008|7|2008R2|8|2012|8.1|2012R2|10|2016|2019|2022|11")
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI Semibold")
GUICtrlSetTip(-1, "Maximum supperted operating system")
$Checkbox17 = GUICtrlCreateCheckbox("CleanTemp", 1042, 772, 180, 20)
GUICtrlSetTip(-1, "Clean the application's TEMP folder")
$Checkbox18 = GUICtrlCreateCheckbox("WaitForProgram", 1042, 682, 180, 20)
GUICtrlSetTip(-1, "Wait for the program to close before  cleanup")
$Checkbox19 = GUICtrlCreateCheckbox("WaitForOtherInstances", 1042, 704, 180, 20)
GUICtrlSetTip(-1, "Wait for other instances before cleanup")
$Checkbox20 = GUICtrlCreateCheckbox("SinglePortableAppInstance", 1042, 638, 180, 20)
GUICtrlSetTip(-1, "Allow only one portable instance of the program")
$Checkbox21 = GUICtrlCreateCheckbox("SingleAppInstance", 1042, 660, 180, 20)
GUICtrlSetTip(-1, "Allow only one running instance")
$Checkbox22 = GUICtrlCreateCheckbox("HideCommandLineWindow", 1042, 748, 180, 20)
GUICtrlSetTip(-1, "Hide the command prompt window for console applications")
$Checkbox23 = GUICtrlCreateCheckbox("NoSpacesInPath", 1042, 726, 180, 20)
GUICtrlSetTip(-1, "Alert the user if this application can't run from a path with spaces in it")
GUICtrlCreateLabel("DirectoryMoveOK:", 770, 675, 260, 20)
$Combo12 = GUICtrlCreateCombo("", 770, 697, 260, 25, BitOR($CBS_DROPDOWN,$CBS_AUTOHSCROLL))
GUICtrlSetData(-1, "warn|yes|no")
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI Semibold")
GUICtrlSetTip(-1, "Can this program change directories? If not, warn the user?")
GUICtrlCreateLabel("SupportsUNC:", 770, 726, 260, 20)
$Combo13 = GUICtrlCreateCombo("", 770, 748, 260, 25, BitOR($CBS_DROPDOWN,$CBS_AUTOHSCROLL))
GUICtrlSetData(-1, "warn|yes|no")
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI Semibold")
GUICtrlSetTip(-1, "Supports being run from an UNC")
$Label7 = GUICtrlCreateLabel("[Launch] Section", 266, 590, 360, 25)
GUICtrlSetFont(-1, 14, 800, 0, "Segoe UI Semibold")
$Icon15 = GUICtrlCreateIcon("C:\Users\Devin\Documents\Axialis Librarian\Icons\INI Generator\Rocket.ico", -0, 232, 587, 32, 32)
$Checkbox24 = GUICtrlCreateCheckbox("LiveMode", 1042, 796, 180, 20)
GUICtrlSetTip(-1, "Copy the portable app to the local hard drive and run it locally")
$Button1 = GUICtrlCreateButton("", 1242, 592, 27, 25, BitOR($BS_PUSHBOX,$BS_FLAT,$BS_ICON))
GUICtrlSetImage(-1, "D:\PortableApps\pac-man-master-rewrite\Other\Source\bin\src\IniGenerator\Help.ico", -1, 0)
GUICtrlSetTip(-1, "[Launch] Help")
GUICtrlSetCursor (-1, 4)
GUICtrlCreateGroup("", -99, -99, 1, 1)
$TabAppInfo = GUICtrlCreateTabItem("AppInfo.ini")
$DependanciesGroup = GUICtrlCreateGroup("", 234, 258, 580, 265, BitOR($GUI_SS_DEFAULT_GROUP,$BS_FLAT))
GUICtrlSetFont(-1, 10, 800, 0, "Segoe UI Semibold")
$Checkbox1 = GUICtrlCreateCheckbox("Services", 550, 436, 140, 20)
GUICtrlSetTip(-1, "Add support for managing Windows Services")
$Checkbox2 = GUICtrlCreateCheckbox("FileRedirection", 550, 388, 140, 20)
GUICtrlSetTip(-1, "Enable support for enabling/disabling file system redirection")
$Checkbox3 = GUICtrlCreateCheckbox("ExecAsUser", 550, 412, 140, 20)
GUICtrlSetTip(-1, "For applications which need to run as normal user but need the launcher to have elevated privileges")
$Checkbox4 = GUICtrlCreateCheckbox("RegRedirection", 550, 340, 140, 20)
GUICtrlSetTip(-1, "Allow for x64 bit registry access by turning on registry redirection ")
$Checkbox5 = GUICtrlCreateCheckbox("RegCopyKeys", 550, 365, 140, 20)
GUICtrlSetTip(-1, "Enable support for copying registry keys to a special hive (HKCU\Software\PortableApps.com)")
$Checkbox6 = GUICtrlCreateCheckbox("Registry", 550, 315, 140, 20)
GUICtrlSetTip(-1, "Allow for manipulation of the Windows Registry")
$DependenciesLabel = GUICtrlCreateLabel("[Dependencies]", 278, 278, 360, 25)
GUICtrlSetFont(-1, 14, 800, 0, "Segoe UI Semibold")
$Icon5 = GUICtrlCreateIcon("C:\Users\Devin\Documents\Axialis Librarian\Icons\INI Generator\Dependencies.ico", -1, 244, 275, 32, 32)
$Label3 = GUICtrlCreateLabel("Java Runtime Environment", 246, 320, 260, 20)
$Combo2 = GUICtrlCreateCombo("none", 246, 341, 260, 25, BitOR($CBS_DROPDOWN,$CBS_AUTOHSCROLL))
GUICtrlSetData(-1, "find|require|none")
GUICtrlSetFont(-1, 8, 800, 0, "Segoe UI")
GUICtrlSetTip(-1, "Add support for the Java Runtime Environment")
$Label4 = GUICtrlCreateLabel("Java Development Kit", 246, 368, 260, 20)
$Combo3 = GUICtrlCreateCombo("none", 246, 389, 260, 25, BitOR($CBS_DROPDOWN,$CBS_AUTOHSCROLL))
GUICtrlSetData(-1, "find|require|none")
GUICtrlSetFont(-1, 8, 800, 0, "Segoe UI")
GUICtrlSetTip(-1, "Add support for the Java Development Kit")
$Label5 = GUICtrlCreateLabel(".NET Developer Platform", 246, 416, 260, 20)
$Combo4 = GUICtrlCreateCombo("none", 246, 437, 260, 25, BitOR($CBS_DROPDOWN,$CBS_AUTOHSCROLL))
GUICtrlSetData(-1, "find|require|none")
GUICtrlSetFont(-1, 8, 800, 0, "Segoe UI")
GUICtrlSetTip(-1, "Add support for .NET developer platform")
$Label6 = GUICtrlCreateLabel("VC++ Runtime Environment", 246, 464, 260, 20)
$Combo5 = GUICtrlCreateCombo("none", 246, 485, 260, 25, BitOR($CBS_DROPDOWN,$CBS_AUTOHSCROLL))
GUICtrlSetData(-1, "find|require|none")
GUICtrlSetFont(-1, 8, 800, 0, "Segoe UI")
GUICtrlSetTip(-1, "Can this program change directories? If not, warn the user?")
$Checkbox7 = GUICtrlCreateCheckbox("RegDLLs", 550, 460, 140, 20)
GUICtrlSetTip(-1, "Add support for handling library (DLLs) file registration")
$Checkbox8 = GUICtrlCreateCheckbox("Tasks", 550, 484, 140, 20)
GUICtrlSetTip(-1, "Add support for removing any Windows Tasks that may be added during the application's runtime")
$Checkbox9 = GUICtrlCreateCheckbox("XML", 702, 315, 100, 20)
GUICtrlSetTip(-1, "Allow support for minipulating XML files")
$Checkbox10 = GUICtrlCreateCheckbox("Ghostscript", 702, 339, 100, 20)
GUICtrlSetTip(-1, "Allow support for minipulating XML files")
$Checkbox11 = GUICtrlCreateCheckbox("Firewall", 702, 363, 100, 20)
GUICtrlSetTip(-1, "Allow support for minipulating the Windows Firewall")
$Checkbox12 = GUICtrlCreateCheckbox("Symlinks", 702, 387, 100, 20)
GUICtrlSetTip(-1, "Add support for managing symbolic links, junctions, and hard/soft links")
$Checkbox13 = GUICtrlCreateCheckbox("Drivers", 702, 411, 100, 20)
GUICtrlSetTip(-1, "Add support for (un)installing device drivers")
$Checkbox14 = GUICtrlCreateCheckbox("Associations", 702, 435, 100, 20)
GUICtrlSetTip(-1, "Add support for filetype associations, handling protocols, and context menu entries")
$Checkbox15 = GUICtrlCreateCheckbox("Fonts", 702, 459, 100, 20)
GUICtrlSetTip(-1, "Add support for (un)installing fonts")
$Checkbox16 = GUICtrlCreateCheckbox("Hosts", 702, 483, 100, 20)
GUICtrlSetTip(-1, "Add support for minipulating the Windows hosts file (requires admin)")
$DependenciesHelpButton = GUICtrlCreateButton("", 774, 280, 27, 25, BitOR($BS_PUSHBOX,$BS_FLAT,$BS_ICON))
GUICtrlSetImage(-1, "D:\PortableApps\pac-man-master-rewrite\Other\Source\bin\src\IniGenerator\Help.ico", -1, 0)
GUICtrlSetTip(-1, "[Activate] Help")
GUICtrlSetCursor (-1, 4)
GUICtrlCreateGroup("", -99, -99, 1, 1)
$DetailsGroup = GUICtrlCreateGroup("", 234, 34, 820, 223, BitOR($GUI_SS_DEFAULT_GROUP,$BS_FLAT))
GUICtrlSetFont(-1, 10, 800, 0, "Segoe UI Semibold")
$NameLabel = GUICtrlCreateLabel("Name:", 246, 89, 260, 20)
$NameInput = GUICtrlCreateInput("", 246, 109, 260, 25, BitOR($GUI_SS_DEFAULT_INPUT,$WS_BORDER), 0)
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI")
GUICtrlSetTip(-1, "Should be the same as AppName in Launcher.ini")
GUICtrlSetCursor (-1, 5)
$AppIDLabel = GUICtrlCreateLabel("AppID", 246, 139, 260, 20)
$AppIDInput = GUICtrlCreateInput("", 246, 161, 259, 25, BitOR($GUI_SS_DEFAULT_INPUT,$WS_BORDER), 0)
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI Semibold")
GUICtrlSetTip(-1, "Globally unique id for the application. Generally just the name without spaces")
$PublisherLabel = GUICtrlCreateLabel("Publisher", 246, 190, 260, 20)
$PublisherInput = GUICtrlCreateInput("", 246, 212, 260, 25, BitOR($GUI_SS_DEFAULT_INPUT,$WS_BORDER), 0)
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI")
GUICtrlSetTip(-1, "The name of the spplication's creator. Either a company's or the software developer")
$HomepageLabel = GUICtrlCreateLabel("Homepage", 514, 89, 260, 20)
$HomepageInput = GUICtrlCreateInput("", 514, 109, 260, 25, BitOR($GUI_SS_DEFAULT_INPUT,$WS_BORDER), 0)
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI")
GUICtrlSetTip(-1, "The publisher's website")
$LanguageLabel = GUICtrlCreateLabel("Language", 782, 89, 260, 20)
$LanguageCombo = GUICtrlCreateCombo("Multilingual", 782, 109, 260, 25, BitOR($GUI_SS_DEFAULT_COMBO,$WS_BORDER))
GUICtrlSetData(-1, "Multilingual|Afrikaans|Albanian|Arabic|Armenian|Basque|Belarusian|Bosnian|Breton|Bulgarian|Catalan|Cibemba|Croatian|Czech|Danish|Dutch|Efik|English|Estonian|Farsi|Finnish|French|Galician|Georgian|German|Greek|Hebrew|Hungarian|Icelandic|Igbo|Indonesian|Irish|Italian|Japanese|Khmer|Korean|Kurdish|Latvian|Lithuanian|Luxembourgish|Macedonian|Malagasy|Malay|Mongolian|Norwegian|NorwegianNynorsk|Pashto|Polish|Portuguese|PortugueseBR|Romanian|Russian|Serbian|SerbianLatin|SimpChinese|Slovak|Slovenian|Spanish|SpanishInternational|Swahili|Swedish|Thai|TradChinese|Turkish|Ukranian|Uzbek|Valencian|Vietnamese|Welsh|Yoruba")
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI")
GUICtrlSetTip(-1, "The language the app is available in")
$CategoryLabel = GUICtrlCreateLabel("Category", 514, 139, 260, 20)
$CategoryCombo = GUICtrlCreateCombo("", 514, 161, 260, 25, BitOR($GUI_SS_DEFAULT_COMBO,$WS_BORDER))
GUICtrlSetData(-1, "Accessibility|Development|Education|Games|Graphics & Pictures|Internet|Music & Video|Office|Security|Utilities")
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI")
GUICtrlSetTip(-1, "The category that the application falls under")
$DescriptionLabel = GUICtrlCreateLabel("Description", 514, 190, 260, 20)
$TrademarksLabel = GUICtrlCreateLabel("Trademarks", 782, 139, 260, 20)
$InstallTypeLabel = GUICtrlCreateLabel("InstallType", 782, 190, 260, 20)
$DetailsLabel = GUICtrlCreateLabel("[Details]", 278, 54, 360, 25)
GUICtrlSetFont(-1, 14, 800, 0, "Segoe UI Semibold")
$DetailsHelpButton = GUICtrlCreateButton("", 1014, 56, 27, 25, BitOR($BS_PUSHBOX,$BS_FLAT,$BS_ICON))
GUICtrlSetImage(-1, "D:\PortableApps\pac-man-master-rewrite\Other\Source\bin\src\IniGenerator\Help.ico", -1, 0)
GUICtrlSetTip(-1, "[Details] Help")
GUICtrlSetCursor (-1, 4)
$DetailsIcon = GUICtrlCreateIcon("C:\Users\Devin\Documents\Axialis Librarian\Icons\INI Generator\FileWrite.ico", -1, 244, 51, 32, 32)
$DescriptionInput = GUICtrlCreateInput("", 514, 212, 260, 25, BitOR($GUI_SS_DEFAULT_INPUT,$WS_BORDER), 0)
GUICtrlSetLimit(-1, 512)
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI")
GUICtrlSetTip(-1, "Brief description of what the application is. Maximum of 512 characters")
$TrademarksInput = GUICtrlCreateInput("", 782, 161, 260, 25, BitOR($GUI_SS_DEFAULT_INPUT,$WS_BORDER), 0)
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI")
GUICtrlSetTip(-1, "Any trademark notifications that should appear")
$InstallTypeInput = GUICtrlCreateInput("", 782, 212, 260, 25, BitOR($GUI_SS_DEFAULT_INPUT,$WS_BORDER), 0)
GUICtrlSetLimit(-1, 512)
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI")
GUICtrlSetTip(-1, "Specific install type. For example: Mozilla Firefox Developer Edition or JDK 25-LTS")
GUICtrlCreateGroup("", -99, -99, 1, 1)
$LicenseGroup = GUICtrlCreateGroup("", 1062, 34, 230, 223, BitOR($GUI_SS_DEFAULT_GROUP,$BS_FLAT))
GUICtrlSetFont(-1, 10, 800, 0, "Segoe UI Semibold")
$LicenseLabel = GUICtrlCreateLabel("[License]", 1106, 54, 80, 25)
GUICtrlSetFont(-1, 14, 800, 0, "Segoe UI Semibold")
$LicenseIcon = GUICtrlCreateIcon("C:\Users\Devin\Documents\Axialis Librarian\Icons\INI Generator\License.ico", -1, 1072, 51, 32, 32)
$LicenseHelpButton = GUICtrlCreateButton("", 1250, 56, 27, 25, BitOR($BS_PUSHBOX,$BS_FLAT,$BS_ICON))
GUICtrlSetImage(-1, "D:\PortableApps\pac-man-master-rewrite\Other\Source\bin\src\IniGenerator\Help.ico", -1, 0)
GUICtrlSetTip(-1, "[License] Help")
GUICtrlSetCursor (-1, 4)
$ShareableCheckbox = GUICtrlCreateCheckbox("Shareable", 1074, 115, 204, 20)
GUICtrlSetTip(-1, "Allow for manipulation of the Windows Registry")
$FreewareCheckbox = GUICtrlCreateCheckbox("Freeware", 1074, 165, 204, 20)
GUICtrlSetTip(-1, "Enable support for copying registry keys to a special hive (HKCU\Software\PortableApps.com)")
$OpenSourceCheckbox = GUICtrlCreateCheckbox("Open Source", 1074, 140, 204, 20)
GUICtrlSetTip(-1, "Allow for x64 bit registry access by turning on registry redirection ")
$EULACheckbox = GUICtrlCreateCheckbox("End User License Agreement", 1074, 92, 196, 20)
GUICtrlSetTip(-1, "For applications which need to run as normal user but need the launcher to have elevated privileges")
$CommercialUseCheckbox = GUICtrlCreateCheckbox("Commercial Use", 1074, 188, 204, 20)
GUICtrlSetTip(-1, "Enable support for enabling/disabling file system redirection")
GUICtrlCreateGroup("", -99, -99, 1, 1)
$FormatGroup = GUICtrlCreateGroup("", 14, 34, 212, 177, BitOR($GUI_SS_DEFAULT_GROUP,$BS_FLAT))
GUICtrlSetFont(-1, 10, 800, 0, "Segoe UI Semibold")
$FormatLabel = GUICtrlCreateLabel("[Format]", 58, 54, 80, 25)
GUICtrlSetFont(-1, 14, 800, 0, "Segoe UI Semibold")
$Icon7 = GUICtrlCreateIcon("C:\Users\Devin\Documents\Axialis Librarian\Icons\INI Generator\PortableApps.ico", -1, 24, 51, 32, 32)
$FormatHelpButton = GUICtrlCreateButton("", 186, 56, 27, 25, BitOR($BS_PUSHBOX,$BS_FLAT,$BS_ICON))
GUICtrlSetImage(-1, "D:\PortableApps\pac-man-master-rewrite\Other\Source\bin\src\IniGenerator\Help.ico", -1, 0)
GUICtrlSetTip(-1, "[Format] Help")
GUICtrlSetCursor (-1, 4)
$TypeLabel = GUICtrlCreateLabel("Type", 26, 89, 188, 20)
GUICtrlSetTip(-1, "PortableApps.comFormat")
$PAFTypeInput = GUICtrlCreateInput("PortableApps.comFormat", 26, 109, 188, 25, BitOR($GUI_SS_DEFAULT_INPUT,$ES_READONLY,$WS_BORDER), 0)
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI")
GUICtrlSetTip(-1, "PortableApps.comFormat")
GUICtrlSetCursor (-1, 5)
$DisplayVersionLabel = GUICtrlCreateLabel("Version", 25, 139, 188, 20)
GUICtrlSetTip(-1, "The version the PortableApps.com Format  is in")
$PAFVersionInput = GUICtrlCreateInput("3.9", 26, 161, 188, 25, BitOR($GUI_SS_DEFAULT_INPUT,$ES_NUMBER,$WS_BORDER), 0)
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI")
GUICtrlSetTip(-1, "The version of the PortableApps.com Format is in")
GUICtrlSetCursor (-1, 5)
GUICtrlCreateGroup("", -99, -99, 1, 1)
$SpecialPathsGroup = GUICtrlCreateGroup("", 14, 402, 212, 121, BitOR($GUI_SS_DEFAULT_GROUP,$BS_FLAT))
GUICtrlSetFont(-1, 10, 800, 0, "Segoe UI Semibold")
$SpecialPathsLabel = GUICtrlCreateLabel("[SpecialPaths]", 58, 422, 120, 25)
GUICtrlSetFont(-1, 14, 800, 0, "Segoe UI Semibold")
$Icon8 = GUICtrlCreateIcon("C:\Users\Devin\Documents\Axialis Librarian\Icons\INI Generator\Plugins.ico", -1, 24, 419, 32, 32)
$SpecialPathsHelpButton = GUICtrlCreateButton("", 186, 424, 27, 25, BitOR($BS_PUSHBOX,$BS_FLAT,$BS_ICON))
GUICtrlSetImage(-1, "D:\PortableApps\pac-man-master-rewrite\Other\Source\bin\src\IniGenerator\Help.ico", -1, 0)
GUICtrlSetTip(-1, "[SpecialPaths] Help")
GUICtrlSetCursor (-1, 4)
$PluginsLabel = GUICtrlCreateLabel("Plugins", 26, 464, 188, 20)
GUICtrlSetTip(-1, "PortableApps.comFormat")
$PluginsInput = GUICtrlCreateInput("none", 26, 484, 188, 25, BitOR($GUI_SS_DEFAULT_INPUT,$WS_BORDER), 0)
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI")
GUICtrlSetTip(-1, "Path to the application’s user-added plugins directory if it is within the App directory")
GUICtrlSetCursor (-1, 5)
GUICtrlCreateGroup("", -99, -99, 1, 1)
$ControlGroup = GUICtrlCreateGroup("", 822, 258, 470, 265, BitOR($GUI_SS_DEFAULT_GROUP,$BS_FLAT))
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI")
$Icon14 = GUICtrlCreateIcon("C:\Users\Devin\Documents\Axialis Librarian\Icons\INI Generator\Control.ico", -1, 832, 275, 32, 32)
$ControlLabel = GUICtrlCreateLabel("[Control]", 866, 278, 80, 25)
GUICtrlSetFont(-1, 14, 800, 0, "Segoe UI Semibold")
$ControlEdit = GUICtrlCreateEdit("", 830, 320, 441, 193, -1, 0)
GUICtrlSetData(-1, StringFormat("[Control]\r\nIcons=2\r\nStart=AppNamePortable.exe\r\nStart1=AppNamePortable.exe\r\nName1=AppName Portable\r\nStart2=AppNamePortable2.exe\r\nName2=AppName Portable Other Part"))
$ControlHelpButton = GUICtrlCreateButton("", 1238, 280, 27, 25, BitOR($BS_PUSHBOX,$BS_FLAT,$BS_ICON))
GUICtrlSetImage(-1, "D:\PortableApps\pac-man-master-rewrite\Other\Source\bin\src\IniGenerator\Help.ico", -1, 0)
GUICtrlSetTip(-1, "[Control] Help")
GUICtrlSetCursor (-1, 4)
GUICtrlCreateGroup("", -99, -99, 1, 1)
$VersionGroup = GUICtrlCreateGroup("", 14, 211, 212, 191, BitOR($GUI_SS_DEFAULT_GROUP,$BS_FLAT))
GUICtrlSetFont(-1, 10, 800, 0, "Segoe UI Semibold")
$VersionLabe = GUICtrlCreateLabel("[Version]", 58, 231, 80, 25)
GUICtrlSetFont(-1, 14, 800, 0, "Segoe UI Semibold")
$Icon6 = GUICtrlCreateIcon("C:\Users\Devin\Documents\Axialis Librarian\Icons\INI Generator\Version.ico", -1, 24, 228, 32, 32)
$VersionHelpButton = GUICtrlCreateButton("", 186, 233, 27, 25, BitOR($BS_PUSHBOX,$BS_FLAT,$BS_ICON))
GUICtrlSetImage(-1, "D:\PortableApps\pac-man-master-rewrite\Other\Source\bin\src\IniGenerator\Help.ico", -1, 0)
GUICtrlSetTip(-1, "[Version] Help")
GUICtrlSetCursor (-1, 4)
$PackageVersionLabel = GUICtrlCreateLabel("Package Version", 26, 266, 188, 20)
GUICtrlSetTip(-1, "PortableApps.comFormat")
$PackageVersionInput = GUICtrlCreateInput("0.0.0.0", 26, 286, 188, 25, BitOR($GUI_SS_DEFAULT_INPUT,$WS_BORDER), 0)
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI")
GUICtrlSetTip(-1, "This must be in 1.2.3.4 format with no other characters")
GUICtrlSetCursor (-1, 5)
$DissplayVersionLabel = GUICtrlCreateLabel("Display Version", 25, 316, 188, 20)
GUICtrlSetTip(-1, "The version the PortableApps.com Format  is in")
$DisplayVersionInput = GUICtrlCreateInput("", 26, 338, 188, 25, BitOR($GUI_SS_DEFAULT_INPUT,$WS_BORDER), 0)
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI")
GUICtrlSetTip(-1, "The user-friendly version. For example: 1.5 Beta or 1.5 RC Rev. 2")
GUICtrlSetCursor (-1, 5)
GUICtrlCreateGroup("", -99, -99, 1, 1)
$TabInstaller = GUICtrlCreateTabItem("Installer.ini")
GUICtrlSetState(-1,$GUI_SHOW)
$Group2 = GUICtrlCreateGroup("", 494, 42, 580, 265, BitOR($GUI_SS_DEFAULT_GROUP,$BS_FLAT))
GUICtrlSetFont(-1, 10, 800, 0, "Segoe UI Semibold")
$Checkbox25 = GUICtrlCreateCheckbox("Services", 810, 220, 140, 20)
GUICtrlSetTip(-1, "Add support for managing Windows Services")
$Checkbox26 = GUICtrlCreateCheckbox("FileRedirection", 810, 172, 140, 20)
GUICtrlSetTip(-1, "Enable support for enabling/disabling file system redirection")
$Checkbox27 = GUICtrlCreateCheckbox("ExecAsUser", 810, 196, 140, 20)
GUICtrlSetTip(-1, "For applications which need to run as normal user but need the launcher to have elevated privileges")
$Checkbox28 = GUICtrlCreateCheckbox("RegRedirection", 810, 124, 140, 20)
GUICtrlSetTip(-1, "Allow for x64 bit registry access by turning on registry redirection ")
$Checkbox29 = GUICtrlCreateCheckbox("RegCopyKeys", 810, 149, 140, 20)
GUICtrlSetTip(-1, "Enable support for copying registry keys to a special hive (HKCU\Software\PortableApps.com)")
$Checkbox30 = GUICtrlCreateCheckbox("Registry", 810, 99, 140, 20)
GUICtrlSetTip(-1, "Allow for manipulation of the Windows Registry")
$Label10 = GUICtrlCreateLabel("[Details] Section", 538, 62, 360, 25)
GUICtrlSetFont(-1, 14, 800, 0, "Segoe UI Semibold")
$Icon9 = GUICtrlCreateIcon("C:\Users\Devin\Documents\Axialis Librarian\Icons\INI Generator\Power.ico", -1, 504, 59, 32, 32)
$Label11 = GUICtrlCreateLabel("Java Runtime Environment", 506, 104, 260, 20)
$Combo1 = GUICtrlCreateCombo("none", 506, 125, 260, 25, BitOR($CBS_DROPDOWN,$CBS_AUTOHSCROLL))
GUICtrlSetData(-1, "find|require|none")
GUICtrlSetFont(-1, 8, 800, 0, "Segoe UI")
GUICtrlSetTip(-1, "Add support for the Java Runtime Environment")
$Label12 = GUICtrlCreateLabel("Java Development Kit", 506, 152, 260, 20)
$Combo6 = GUICtrlCreateCombo("none", 506, 173, 260, 25, BitOR($CBS_DROPDOWN,$CBS_AUTOHSCROLL))
GUICtrlSetData(-1, "find|require|none")
GUICtrlSetFont(-1, 8, 800, 0, "Segoe UI")
GUICtrlSetTip(-1, "Add support for the Java Development Kit")
$Label13 = GUICtrlCreateLabel(".NET Developer Platform", 506, 200, 260, 20)
$Combo7 = GUICtrlCreateCombo("none", 506, 221, 260, 25, BitOR($CBS_DROPDOWN,$CBS_AUTOHSCROLL))
GUICtrlSetData(-1, "find|require|none")
GUICtrlSetFont(-1, 8, 800, 0, "Segoe UI")
GUICtrlSetTip(-1, "Add support for .NET developer platform")
$Label14 = GUICtrlCreateLabel("VC++ Runtime Environment", 506, 248, 260, 20)
$Combo8 = GUICtrlCreateCombo("none", 506, 269, 260, 25, BitOR($CBS_DROPDOWN,$CBS_AUTOHSCROLL))
GUICtrlSetData(-1, "find|require|none")
GUICtrlSetFont(-1, 8, 800, 0, "Segoe UI")
GUICtrlSetTip(-1, "Can this program change directories? If not, warn the user?")
$Checkbox31 = GUICtrlCreateCheckbox("RegDLLs", 810, 244, 140, 20)
GUICtrlSetTip(-1, "Add support for handling library (DLLs) file registration")
$Checkbox32 = GUICtrlCreateCheckbox("Tasks", 810, 268, 140, 20)
GUICtrlSetTip(-1, "Add support for removing any Windows Tasks that may be added during the application's runtime")
$Checkbox33 = GUICtrlCreateCheckbox("XML", 962, 99, 100, 20)
GUICtrlSetTip(-1, "Allow support for minipulating XML files")
$Checkbox34 = GUICtrlCreateCheckbox("Ghostscript", 962, 123, 100, 20)
GUICtrlSetTip(-1, "Allow support for minipulating XML files")
$Checkbox35 = GUICtrlCreateCheckbox("Firewall", 962, 147, 100, 20)
GUICtrlSetTip(-1, "Allow support for minipulating the Windows Firewall")
$Checkbox36 = GUICtrlCreateCheckbox("Symlinks", 962, 171, 100, 20)
GUICtrlSetTip(-1, "Add support for managing symbolic links, junctions, and hard/soft links")
$Checkbox37 = GUICtrlCreateCheckbox("Drivers", 962, 195, 100, 20)
GUICtrlSetTip(-1, "Add support for (un)installing device drivers")
$Checkbox38 = GUICtrlCreateCheckbox("Associations", 962, 219, 100, 20)
GUICtrlSetTip(-1, "Add support for filetype associations, handling protocols, and context menu entries")
$Checkbox39 = GUICtrlCreateCheckbox("Fonts", 962, 243, 100, 20)
GUICtrlSetTip(-1, "Add support for (un)installing fonts")
$Checkbox40 = GUICtrlCreateCheckbox("Hosts", 962, 267, 100, 20)
GUICtrlSetTip(-1, "Add support for minipulating the Windows hosts file (requires admin)")
$Button5 = GUICtrlCreateButton("", 1034, 64, 27, 25, BitOR($BS_PUSHBOX,$BS_FLAT,$BS_ICON))
GUICtrlSetImage(-1, "D:\PortableApps\pac-man-master-rewrite\Other\Source\bin\src\IniGenerator\Help.ico", -1, 0)
GUICtrlSetTip(-1, "[Activate] Help")
GUICtrlSetCursor (-1, 4)
GUICtrlCreateGroup("", -99, -99, 1, 1)
$Group4 = GUICtrlCreateGroup("", 14, 306, 1060, 257, BitOR($GUI_SS_DEFAULT_GROUP,$BS_FLAT))
GUICtrlSetFont(-1, 10, 800, 0, "Segoe UI Semibold")
$Label15 = GUICtrlCreateLabel("AppName:", 26, 361, 260, 20)
$Input4 = GUICtrlCreateInput("", 26, 381, 260, 25, BitOR($GUI_SS_DEFAULT_INPUT,$WS_BORDER), 0)
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI")
GUICtrlSetTip(-1, "Should be the same as AppName in AppInfo.ini")
GUICtrlSetCursor (-1, 5)
GUICtrlCreateLabel("ProgramExecutable: *", 26, 411, 260, 20)
GUICtrlCreateInput("", 26, 433, 259, 25, BitOR($GUI_SS_DEFAULT_INPUT,$WS_BORDER), 0)
GUICtrlSetTip(-1, "Path to the executable, relative to App directory")
GUICtrlCreateLabel("ProgramExecutable64:", 26, 462, 260, 20)
GUICtrlCreateInput("", 26, 484, 260, 25, BitOR($GUI_SS_DEFAULT_INPUT,$WS_BORDER), 0)
GUICtrlSetFont(-1, 10, 800, 0, "Segoe UI")
GUICtrlSetTip(-1, "Path to thex64 version of the program executable, relative to the App directory")
GUICtrlCreateLabel("ProgramExecutableWhenParameters:", 26, 509, 260, 20)
GUICtrlCreateInput("", 26, 529, 260, 25, BitOR($GUI_SS_DEFAULT_INPUT,$WS_BORDER), 0)
GUICtrlSetFont(-1, 10, 800, 0, "Segoe UI")
GUICtrlSetTip(-1, "The executable to use when command line parameters are passed")
GUICtrlCreateLabel("CommandLineArguments:", 294, 361, 260, 20)
GUICtrlCreateInput("", 294, 381, 260, 25, BitOR($GUI_SS_DEFAULT_INPUT,$WS_BORDER), 0)
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI")
GUICtrlSetTip(-1, "Default parameters to pass to the application")
GUICtrlCreateLabel("WorkingDirectory:", 294, 509, 260, 20)
GUICtrlCreateInput("", 294, 529, 260, 25, BitOR($GUI_SS_DEFAULT_INPUT,$WS_BORDER), 0)
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI")
GUICtrlSetTip(-1, "The working directory for the application")
GUICtrlCreateLabel("RunAsAdmin:", 562, 361, 260, 20)
GUICtrlCreateCombo("", 562, 381, 260, 25, BitOR($GUI_SS_DEFAULT_COMBO,$WS_BORDER))
GUICtrlSetData(-1, "none|try|force|compile-force")
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI")
GUICtrlSetTip(-1, "Administrative privilege requirements")
GUICtrlCreateLabel("MinOS:", 294, 411, 260, 20)
GUICtrlCreateCombo("", 294, 433, 260, 25, BitOR($GUI_SS_DEFAULT_COMBO,$WS_BORDER))
GUICtrlSetData(-1, "|2000|XP|2003|Vista|2008|7|2008R2|8|2012|8.1|2012R2|10|2016|2019|2022|11")
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI")
GUICtrlSetTip(-1, "Minimum required operating system")
GUICtrlCreateLabel("MaxOS:", 294, 462, 260, 20)
GUICtrlCreateCombo("", 294, 484, 260, 25, BitOR($CBS_DROPDOWN,$CBS_AUTOHSCROLL))
GUICtrlSetData(-1, "|2000|XP|2003|Vista|2008|7|2008R2|8|2012|8.1|2012R2|10|2016|2019|2022|11")
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI")
GUICtrlSetTip(-1, "Maximum supperted operating system")
$Checkbox41 = GUICtrlCreateCheckbox("CleanTemp", 834, 508, 180, 20)
GUICtrlSetTip(-1, "Clean the application's TEMP folder")
$Checkbox42 = GUICtrlCreateCheckbox("WaitForProgram", 834, 418, 180, 20)
GUICtrlSetTip(-1, "Wait for the program to close before  cleanup")
$Checkbox43 = GUICtrlCreateCheckbox("WaitForOtherInstances", 834, 440, 180, 20)
GUICtrlSetTip(-1, "Wait for other instances before cleanup")
$Checkbox44 = GUICtrlCreateCheckbox("SinglePortableAppInstance", 834, 374, 180, 20)
GUICtrlSetTip(-1, "Allow only one portable instance of the program")
$Checkbox45 = GUICtrlCreateCheckbox("SingleAppInstance", 834, 396, 180, 20)
GUICtrlSetTip(-1, "Allow only one running instance")
$Checkbox46 = GUICtrlCreateCheckbox("HideCommandLineWindow", 834, 484, 180, 20)
GUICtrlSetTip(-1, "Hide the command prompt window for console applications")
$Checkbox47 = GUICtrlCreateCheckbox("NoSpacesInPath", 834, 462, 180, 20)
GUICtrlSetTip(-1, "Alert the user if this application can't run from a path with spaces in it")
GUICtrlCreateLabel("DirectoryMoveOK:", 562, 411, 260, 20)
GUICtrlCreateCombo("", 562, 433, 260, 25, BitOR($CBS_DROPDOWN,$CBS_AUTOHSCROLL))
GUICtrlSetData(-1, "warn|yes|no")
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI")
GUICtrlSetTip(-1, "Can this program change directories? If not, warn the user?")
GUICtrlCreateLabel("SupportsUNC:", 562, 462, 260, 20)
GUICtrlCreateCombo("", 562, 484, 260, 25, BitOR($CBS_DROPDOWN,$CBS_AUTOHSCROLL))
GUICtrlSetData(-1, "warn|yes|no")
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI")
GUICtrlSetTip(-1, "Supports being run from an UNC")
$Label16 = GUICtrlCreateLabel("[Details] Section", 58, 326, 360, 25)
GUICtrlSetFont(-1, 14, 800, 0, "Segoe UI Semibold")
$Icon10 = GUICtrlCreateIcon("C:\Users\Devin\Documents\Axialis Librarian\Icons\INI Generator\Details.ico", -1, 24, 323, 32, 32)
$Checkbox48 = GUICtrlCreateCheckbox("LiveMode", 834, 532, 180, 20)
GUICtrlSetTip(-1, "Copy the portable app to the local hard drive and run it locally")
$Button6 = GUICtrlCreateButton("", 1034, 328, 27, 25, BitOR($BS_PUSHBOX,$BS_FLAT,$BS_ICON))
GUICtrlSetImage(-1, "D:\PortableApps\pac-man-master-rewrite\Other\Source\bin\src\IniGenerator\Help.ico", -1, 0)
GUICtrlSetTip(-1, "[Launch] Help")
GUICtrlSetCursor (-1, 4)
GUICtrlCreateGroup("", -99, -99, 1, 1)
$Group5 = GUICtrlCreateGroup("", 246, 42, 244, 193, BitOR($GUI_SS_DEFAULT_GROUP,$BS_FLAT))
GUICtrlSetFont(-1, 10, 800, 0, "Segoe UI Semibold")
$Label17 = GUICtrlCreateLabel("[License] Section", 290, 62, 144, 25)
GUICtrlSetFont(-1, 14, 800, 0, "Segoe UI Semibold")
$Icon11 = GUICtrlCreateIcon("C:\Users\Devin\Documents\Axialis Librarian\Icons\INI Generator\EULA.ico", -1, 256, 59, 32, 32)
$Button7 = GUICtrlCreateButton("", 450, 64, 27, 25, BitOR($BS_PUSHBOX,$BS_FLAT,$BS_ICON))
GUICtrlSetImage(-1, "D:\PortableApps\pac-man-master-rewrite\Other\Source\bin\src\IniGenerator\Help.ico", -1, 0)
GUICtrlSetTip(-1, "[Activate] Help")
GUICtrlSetCursor (-1, 4)
$Checkbox49 = GUICtrlCreateCheckbox("Shareable", 274, 99, 204, 20)
GUICtrlSetTip(-1, "Allow for manipulation of the Windows Registry")
$Checkbox50 = GUICtrlCreateCheckbox("Freeware", 274, 149, 204, 20)
GUICtrlSetTip(-1, "Enable support for copying registry keys to a special hive (HKCU\Software\PortableApps.com)")
$Checkbox51 = GUICtrlCreateCheckbox("Open Source", 274, 124, 204, 20)
GUICtrlSetTip(-1, "Allow for x64 bit registry access by turning on registry redirection ")
$Checkbox52 = GUICtrlCreateCheckbox("End User License Agreement", 274, 196, 204, 20)
GUICtrlSetTip(-1, "For applications which need to run as normal user but need the launcher to have elevated privileges")
$Checkbox53 = GUICtrlCreateCheckbox("Commercial Use", 274, 172, 204, 20)
GUICtrlSetTip(-1, "Enable support for enabling/disabling file system redirection")
GUICtrlCreateGroup("", -99, -99, 1, 1)
$Group6 = GUICtrlCreateGroup("", 14, 42, 228, 177, BitOR($GUI_SS_DEFAULT_GROUP,$BS_FLAT))
GUICtrlSetFont(-1, 10, 800, 0, "Segoe UI Semibold")
$Label18 = GUICtrlCreateLabel("[Format]", 58, 62, 80, 25)
GUICtrlSetFont(-1, 14, 800, 0, "Segoe UI Semibold")
$Icon12 = GUICtrlCreateIcon("C:\Users\Devin\Documents\Axialis Librarian\Icons\INI Generator\PortableApps.ico", -1, 24, 59, 32, 32)
$Button8 = GUICtrlCreateButton("", 202, 64, 27, 25, BitOR($BS_PUSHBOX,$BS_FLAT,$BS_ICON))
GUICtrlSetImage(-1, "D:\PortableApps\pac-man-master-rewrite\Other\Source\bin\src\IniGenerator\Help.ico", -1, 0)
GUICtrlSetTip(-1, "[Activate] Help")
GUICtrlSetCursor (-1, 4)
$Label19 = GUICtrlCreateLabel("Type", 26, 104, 156, 20)
GUICtrlSetTip(-1, "PortableApps.comFormat")
$Input5 = GUICtrlCreateInput("PortableApps.comFormat", 26, 124, 156, 25, BitOR($GUI_SS_DEFAULT_INPUT,$ES_READONLY,$WS_BORDER), 0)
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI")
GUICtrlSetTip(-1, "PortableApps.comFormat")
GUICtrlSetCursor (-1, 5)
$Label20 = GUICtrlCreateLabel("Version", 25, 152, 156, 20)
GUICtrlSetTip(-1, "The version the PortableApps.com Format  is in")
$Input6 = GUICtrlCreateInput("3.9", 26, 172, 156, 25, BitOR($GUI_SS_DEFAULT_INPUT,$ES_NUMBER,$WS_BORDER), 0)
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI")
GUICtrlSetTip(-1, "The version of the PortableApps.com Format is in")
GUICtrlSetCursor (-1, 5)
GUICtrlCreateGroup("", -99, -99, 1, 1)
$Group7 = GUICtrlCreateGroup("", 1078, 42, 212, 121, BitOR($GUI_SS_DEFAULT_GROUP,$BS_FLAT))
GUICtrlSetFont(-1, 10, 800, 0, "Segoe UI Semibold")
$Label21 = GUICtrlCreateLabel("[Format]", 1122, 62, 80, 25)
GUICtrlSetFont(-1, 14, 800, 0, "Segoe UI Semibold")
$Icon13 = GUICtrlCreateIcon("C:\Users\Devin\Documents\Axialis Librarian\Icons\INI Generator\PortableApps.ico", -1, 1088, 59, 32, 32)
$Button9 = GUICtrlCreateButton("", 1250, 64, 27, 25, BitOR($BS_PUSHBOX,$BS_FLAT,$BS_ICON))
GUICtrlSetImage(-1, "D:\PortableApps\pac-man-master-rewrite\Other\Source\bin\src\IniGenerator\Help.ico", -1, 0)
GUICtrlSetTip(-1, "[Activate] Help")
GUICtrlSetCursor (-1, 4)
$Label22 = GUICtrlCreateLabel("Type", 1090, 104, 156, 20)
GUICtrlSetTip(-1, "PortableApps.comFormat")
$Input7 = GUICtrlCreateInput("PortableApps.comFormat", 1090, 124, 156, 25, BitOR($GUI_SS_DEFAULT_INPUT,$ES_READONLY,$WS_BORDER), 0)
GUICtrlSetFont(-1, 10, 400, 0, "Segoe UI")
GUICtrlSetTip(-1, "PortableApps.comFormat")
GUICtrlSetCursor (-1, 5)
GUICtrlCreateGroup("", -99, -99, 1, 1)
GUICtrlCreateTabItem("")
GUICtrlCreateLabel("INI Configuration Generator - Launcher | AppInfo | Installer", 76, -35, 280, 18)
GUICtrlSetFont(-1, 8, 400, 0, "Segoe UI Semilight")
GUICtrlSetColor(-1, 0x0A2C2A)
GUICtrlCreateLabel("PortableApps Compiler", 76, -65, 222, 32)
GUICtrlSetFont(-1, 16, 400, 0, "Segoe UI")
Dim $GeneratorGUI_AccelTable[11][2] = [["{ENTER}", $NewInstaller],["{NUM 5}", $FileSaveAs],["{TAB}", $tbFileRecent],["{TAB}", $MenuItem11],["^m", $tbEditRedo],["!+p", $tbEditImport],["{BS}", $tbViewFont],["{ENTER}", $tbFontCourierNew],["{BS}", $tbFontLucidaConsole],["{ENTER}", $tbFontSeogeUI],["{NUM 5}", $tbLaunchCMD]]
GUISetAccelerators($GeneratorGUI_AccelTable)
GUISetState(@SW_SHOW)
_GUIScrollbars_Generate($GeneratorGUI, 1375, 800)
#EndRegion ### END Koda GUI section ###
While 1
    $nMsg = GUIGetMsg()
    Switch $nMsg
        Case $GUI_EVENT_CLOSE
            Exit

        Case $File
        Case $MenuItem7
        Case $MenuItem6
        Case $Edit
        Case $MenuItem4
        Case $MenuItem5
        Case $tbView
        Case $MenuItem3
        Case $tbTools
        Case $MenuItem2
        Case $tbHelp
        Case $MenuItem1
        Case $GeneratorGUI
        Case $GeneratorGUI
        Case $GeneratorGUI
        Case $GeneratorGUI
        Case $Icon1
        Case $Tab1
        Case $AppNameLabel
        Case $AppNameInput
        Case $ProgramExecutableInput
        Case $ProgramExecutable64Input
        Case $ProgramEXEParametersInput
        Case $CMDLineArgsInput
        Case $WorkingDirInput
        Case $RunAsAdminCombo
        Case $MinOSCombo
        Case $MaxOSCombo
        Case $CleanTempCheckbox
        Case $WaitForProgramCheckbox
        Case $WaitForOtherInstancesCheckbox
        Case $SinglePortableAppInstanceCheckbox
        Case $SingleAppInstanceCheckbox
        Case $HideCommandLineWindowCheckbox
        Case $NoSpacesInPathCheckbox
        Case $DirMoveOKCombo
        Case $SupportsUNCCombo
        Case $LaunchSection
        Case $Icon2
        Case $LiveModeCheckbox
        Case $LaunchHelpButton
        Case $ServicesCheckbox
        Case $FileRedirection
        Case $ExecAsUserCheckbox
        Case $RegRedirectionCheckbox
        Case $RegCopyKeysCheckbox
        Case $RrgistryCheckbox
        Case $Label2
        Case $Icon3
        Case $JavaRuntimeLabel
        Case $JavaRuntimeCombo
        Case $JDKRuntimeLabel
        Case $JDKRumtimeCombo
        Case $DotNetRuntimeLabel
        Case $DotNetRuntimeCombo
        Case $VCRuntimeLabel1
        Case $VCRuntimeCombo
        Case $RegDllCheckbox
        Case $TasksCheckbox
        Case $XMLCheckbox
        Case $GhostscriptCheckbox
        Case $FirewallCheckbox
        Case $SymlinksCheckbox
        Case $DriversCheckbox
        Case $AssociationsCheckbox
        Case $FontsCheckbox
        Case $HostsCheckbox
        Case $ActivateHelpButton
        Case $Icon4
        Case $EnvironmentLabel
        Case $EnvironmentEdit
        Case $EnvironmentHelpButton
        Case $Label1
        Case $Input1
        Case $Input2
        Case $Input3
        Case $Input8
        Case $Input9
        Case $Input10
        Case $Combo9
        Case $Combo10
        Case $Combo11
        Case $Checkbox17
        Case $Checkbox18
        Case $Checkbox19
        Case $Checkbox20
        Case $Checkbox21
        Case $Checkbox22
        Case $Checkbox23
        Case $Combo12
        Case $Combo13
        Case $Label7
        Case $Icon15
        Case $Checkbox24
        Case $Button1
        Case $Checkbox1
        Case $Checkbox2
        Case $Checkbox3
        Case $Checkbox4
        Case $Checkbox5
        Case $Checkbox6
        Case $DependenciesLabel
        Case $Icon5
        Case $Label3
        Case $Combo2
        Case $Label4
        Case $Combo3
        Case $Label5
        Case $Combo4
        Case $Label6
        Case $Combo5
        Case $Checkbox7
        Case $Checkbox8
        Case $Checkbox9
        Case $Checkbox10
        Case $Checkbox11
        Case $Checkbox12
        Case $Checkbox13
        Case $Checkbox14
        Case $Checkbox15
        Case $Checkbox16
        Case $DependenciesHelpButton
        Case $NameLabel
        Case $NameInput
        Case $AppIDLabel
        Case $AppIDInput
        Case $PublisherLabel
        Case $PublisherInput
        Case $HomepageLabel
        Case $HomepageInput
        Case $LanguageLabel
        Case $LanguageCombo
        Case $CategoryLabel
        Case $CategoryCombo
        Case $DescriptionLabel
        Case $TrademarksLabel
        Case $InstallTypeLabel
        Case $DetailsLabel
        Case $DetailsHelpButton
        Case $DetailsIcon
        Case $DescriptionInput
        Case $TrademarksInput
        Case $InstallTypeInput
        Case $LicenseLabel
        Case $LicenseIcon
        Case $LicenseHelpButton
        Case $ShareableCheckbox
        Case $FreewareCheckbox
        Case $OpenSourceCheckbox
        Case $EULACheckbox
        Case $CommercialUseCheckbox
        Case $FormatLabel
        Case $Icon7
        Case $FormatHelpButton
        Case $TypeLabel
        Case $PAFTypeInput
        Case $DisplayVersionLabel
        Case $PAFVersionInput
        Case $SpecialPathsLabel
        Case $Icon8
        Case $SpecialPathsHelpButton
        Case $PluginsLabel
        Case $PluginsInput
        Case $Icon14
        Case $ControlLabel
        Case $ControlEdit
        Case $ControlHelpButton
        Case $VersionLabe
        Case $Icon6
        Case $VersionHelpButton
        Case $PackageVersionLabel
        Case $PackageVersionInput
        Case $DissplayVersionLabel
        Case $DisplayVersionInput
        Case $Checkbox25
        Case $Checkbox26
        Case $Checkbox27
        Case $Checkbox28
        Case $Checkbox29
        Case $Checkbox30
        Case $Label10
        Case $Icon9
        Case $Label11
        Case $Combo1
        Case $Label12
        Case $Combo6
        Case $Label13
        Case $Combo7
        Case $Label14
        Case $Combo8
        Case $Checkbox31
        Case $Checkbox32
        Case $Checkbox33
        Case $Checkbox34
        Case $Checkbox35
        Case $Checkbox36
        Case $Checkbox37
        Case $Checkbox38
        Case $Checkbox39
        Case $Checkbox40
        Case $Button5
        Case $Label15
        Case $Input4
        Case $Checkbox41
        Case $Checkbox42
        Case $Checkbox43
        Case $Checkbox44
        Case $Checkbox45
        Case $Checkbox46
        Case $Checkbox47
        Case $Label16
        Case $Icon10
        Case $Checkbox48
        Case $Button6
        Case $Label17
        Case $Icon11
        Case $Button7
        Case $Checkbox49
        Case $Checkbox50
        Case $Checkbox51
        Case $Checkbox52
        Case $Checkbox53
        Case $Label18
        Case $Icon12
        Case $Button8
        Case $Label19
        Case $Input5
        Case $Label20
        Case $Input6
        Case $Label21
        Case $Icon13
        Case $Button9
        Case $Label22
        Case $Input7
    EndSwitch
    _GUIScrollbars_EventMonitor()
WEnd
