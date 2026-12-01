#Requires AutoHotkey v2.0
SendMode "Event"
SetKeyDelay 2, 2  ; Key delay 2ms, press duration 2ms

isRunning := false
isClicking := false

; Press F1 to start the weapon switch loop, press F1 again to stop immediately
F1:: {
    global isRunning
    isRunning := !isRunning
    if isRunning {
        SetTimer(DoCombo, 1)  ; Run next cycle 1ms after each round finishes
        ToolTip("Weapon Switch: ON")
    } else {
        SetTimer(DoCombo, 0)
        ToolTip("Weapon Switch: OFF")
    }
    SetTimer(HideToolTip, -1000)  ; Auto-hide tooltip after 1 second
}

; Press F3 to start auto left-click (3 times/sec), press F3 again to stop immediately
F3:: {
    global isClicking
    isClicking := !isClicking
    if isClicking {
        DoClick()
        SetTimer(DoClick, 333)  ; Click 3 times per second (~333ms interval)
        ToolTip("Auto Click: ON (3/sec)")
    } else {
        SetTimer(DoClick, 0)
        ToolTip("Auto Click: OFF")
    }
    SetTimer(HideToolTip, -1000)  ; Auto-hide tooltip after 1 second
}

HideToolTip() {
    ToolTip()
}

DoClick() {
    global isClicking
    if !isClicking
        return
    Click  ; Left-click in place without moving the cursor
}

DoCombo() {
    global isRunning
    if !isRunning
        return
    ;Click           ; Left-click in place without moving the cursor
	Sleep 2
    if !isRunning
        return
    Send "1"
	Sleep 2
    if !isRunning
        return
    Send "3"
    Sleep 2
    if !isRunning
        return
    Send "4"
    Sleep 2
    if !isRunning
        return
    Send "5"
    Sleep 2
    if !isRunning
        return
    Send "6"
	Sleep 2
    if !isRunning
        return
    Send "7"
	Sleep 2
    if !isRunning
        return
    Send "8"
	Sleep 2
    if !isRunning
        return
    Send "9"
	Sleep 2
    if !isRunning
        return
    Send "0"
}