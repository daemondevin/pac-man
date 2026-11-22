#include <ButtonConstants.au3>
#include <ComboConstants.au3>
#include <EditConstants.au3>
#include <GUIConstantsEx.au3>
#include <GuiStatusBar.au3>
#include <StaticConstants.au3>
#include <TabConstants.au3>
#include <WindowsConstants.au3>
#include <GUIScrollBars.au3>
#include <ScrollBarConstants.au3>


Global Const $CONTENT_HEIGHT = 1200 ; height of your scrollable area

; Global scroll Y position
Global $g_iScrollY = 0
;Global $g_hContent, $g_hTabPage, $tSI, $tagSCROLLINFO

Example()

Func Example()
    ; === Main GUI ===
    Local $hGUI = GUICreate("Scrollable Tab Example", 500, 450)

    ; === Tab Control ===
    Local $idTab = GUICtrlCreateTab(10, 10, 480, 430)

    GUICtrlCreateTabItem("Settings")

    ; === Real child window inside tab page ===
    $g_hTabPage = GUICreate("", 460, 400, 20, 50, _
        BitOR($WS_CHILD, $WS_VSCROLL), -1, $hGUI)

    ; === Scrollable content window ===
    $g_hContent = GUICreate("", 440, $CONTENT_HEIGHT, 0, 0, $WS_CHILD, -1, $g_hTabPage)

    GUICtrlCreateLabel("Scrollable content inside a TAB", 10, 10, 300, 20)
    For $i = 1 To 40
        GUICtrlCreateInput("Input " & $i, 20, 40 + ($i * 25), 200, 22)
    Next

    GUISetState(@SW_SHOW, $g_hContent)
    GUISetState(@SW_SHOW, $g_hTabPage)

    GUICtrlCreateTabItem("") ; close tab block

    GUISetState(@SW_SHOW, $hGUI)

    ; === Configure scrollbar ===
    _SetupScrollbar($g_hTabPage, $CONTENT_HEIGHT, 400)

    ; === Register WM_VSCROLL message ===
    GUIRegisterMsg($WM_VSCROLL, "_WM_VSCROLL_Handler")

    ; === Main Loop ===
    While True
        Switch GUIGetMsg()
            Case $GUI_EVENT_CLOSE
                Exit
        EndSwitch
    WEnd
EndFunc


; ===========================================================
; Scrollbar Initialization
; ===========================================================
Func _SetupScrollbar($hWnd, $iContentHeight, $iViewportHeight)
    $tSI = DllStructCreate($tagSCROLLINFO)
    DllStructSetData($tSI, "cbSize", DllStructGetSize($tSI))
    DllStructSetData($tSI, "fMask", BitOR($SIF_RANGE, $SIF_PAGE, $SIF_POS))
    DllStructSetData($tSI, "nMin", 0)
    DllStructSetData($tSI, "nMax", $iContentHeight)
    DllStructSetData($tSI, "nPage", $iViewportHeight)

    DllCall("user32.dll", "int", "SetScrollInfo", _
        "hwnd", $hWnd, _
        "int", $SB_VERT, _
        "ptr", DllStructGetPtr($tSI), _
        "int", True)
EndFunc


; ===========================================================
; WM_VSCROLL handler (works in GUIGetMsg mode!)
; ===========================================================
Func _WM_VSCROLL_Handler($hWnd, $Msg, $wParam, $lParam)
    If $hWnd <> $g_hTabPage Then Return $GUI_RUNDEFMSG

    tSI = DllStructCreate($tagSCROLLINFO)
    DllStructSetData($tSI, "cbSize", DllStructGetSize($tSI))
    DllStructSetData($tSI, "fMask", $SIF_ALL)

    ; Read scroll info
    DllCall("user32.dll", "int", "GetScrollInfo", _
        "hwnd", $hWnd, _
        "int", $SB_VERT, _
        "ptr", DllStructGetPtr($tSI))

    ; Extract new scroll position
    $g_iScrollY = DllStructGetData($tSI, "nPos")

    ; Move the content panel
    ControlMove($g_hContent, "", "", 0, -$g_iScrollY)

    Return 0
EndFunc
