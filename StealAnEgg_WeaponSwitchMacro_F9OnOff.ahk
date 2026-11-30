#Requires AutoHotkey v2.0
SendMode "Event"
SetKeyDelay 2, 2  ; Key delay 2ms, press duration 2ms

isRunning := false

; Press F9 to start the loop, press F9 again to stop immediately
F9:: {
    global isRunning
    isRunning := !isRunning
    if isRunning {
        SetTimer(DoCombo, 1)  ; Run next cycle 1ms after each round finishes
        ToolTip("Weapon Switch: ON")
    } else {
        SetTimer(DoCombo, 0)
        ToolTip("Weapon Switch: OFF")
    }
    SetTimer(() => ToolTip(), -1000)  ; Auto-hide tooltip after 1 second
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