#include <GUIConstantsEx.au3>
#include <GuiListView.au3>
#include <MsgBoxConstants.au3>
#include <Array.au3>

Opt("MustDeclareVars", 1)

Global $g_sLoadedFile = ""      ; stores the open INI file path
Global $g_lv               ; listview ID
Global $g_txtValue         ; edit control for value editing

; -----------------------------
; MAIN GUI
; -----------------------------
Local $hGUI = GUICreate("INI Editor", 600, 400)

$g_lv = GUICtrlCreateListView("Section|Key|Value", 10, 10, 580, 300)
Global $btnLoad = GUICtrlCreateButton("Load INI", 10, 320, 130, 30)
Global $btnSave = GUICtrlCreateButton("Save Changes", 150, 320, 130, 30)

GUICtrlCreateLabel("Selected Value:", 10, 360, 120, 20)
$g_txtValue = GUICtrlCreateInput("", 130, 355, 350, 25)
Global $btnApply = GUICtrlCreateButton("Apply Change", 490, 355, 100, 25)

GUISetState()


; -----------------------------
; MAIN LOOP
; -----------------------------
While 1
    Local $msg = GUIGetMsg()

    Switch $msg

        Case $GUI_EVENT_CLOSE
            Exit

        Case $btnLoad
            LoadIniToGui($g_lv)

        Case $btnApply
            ApplyValueChange()

        Case $btnSave
            SaveIniChanges()

        Case $g_lv
            OnListViewClick()

    EndSwitch
WEnd



; ===================================================================
; FUNCTION: Load INI ? Populate ListView
; ===================================================================
Func LoadIniToGui($hListView)
    Local $sFile = FileOpenDialog("Select INI", @ScriptDir, "INI (*.ini)", 1)
    If @error Or $sFile = "" Then Return

    ; Save path
    $g_sLoadedFile = $sFile

    ; clear old data
    _GUICtrlListView_DeleteAllItems($hListView)

    ; read sections
    Local $aSections = IniReadSectionNames($sFile)
    If @error Then
        MsgBox(16, "Error", "Could not read sections.")
        Return
    EndIf

    ; populate
    For $i = 1 To $aSections[0]
        Local $sSec = $aSections[$i]
        Local $aKeys = IniReadSection($sFile, $sSec)
        If @error Then ContinueLoop

        For $k = 1 To $aKeys[0][0]
            Local $key = $aKeys[$k][0]
            Local $val = $aKeys[$k][1]
            GUICtrlCreateListViewItem($sSec & "|" & $key & "|" & $val, $hListView)
        Next
    Next
EndFunc



; ===================================================================
; FUNCTION: When a row is clicked ? show value in edit box
; ===================================================================
Func OnListViewClick()
    Local $idx = _GUICtrlListView_GetSelectedIndices($g_lv, True)
    If @error Or $idx[0] = 0 Then Return

    Local $row = $idx[1]
    Local $value = _GUICtrlListView_GetItemText($g_lv, $row, 2)

    GUICtrlSetData($g_txtValue, $value)
EndFunc



; ===================================================================
; FUNCTION: Apply value change to ListView (not saved yet)
; ===================================================================
Func ApplyValueChange()
    Local $idx = _GUICtrlListView_GetSelectedIndices($g_lv, True)
    If @error Or $idx[0] = 0 Then Return

    Local $row = $idx[1]
    Local $newValue = GUICtrlRead($g_txtValue)

    _GUICtrlListView_SetItemText($g_lv, $row, $newValue, 2)
EndFunc



; ===================================================================
; FUNCTION: Save all ListView modifications back to INI file
; ===================================================================
Func SaveIniChanges()
    If $g_sLoadedFile = "" Then
        MsgBox(48, "Warning", "Load an INI file first.")
        Return
    EndIf

    Local $count = _GUICtrlListView_GetItemCount($g_lv)

    For $i = 0 To $count - 1
        Local $sec  = _GUICtrlListView_GetItemText($g_lv, $i, 0)
        Local $key  = _GUICtrlListView_GetItemText($g_lv, $i, 1)
        Local $val  = _GUICtrlListView_GetItemText($g_lv, $i, 2)

        IniWrite($g_sLoadedFile, $sec, $key, $val)
    Next

    MsgBox(64, "Saved", "All changes have been written to the INI file.")
EndFunc
