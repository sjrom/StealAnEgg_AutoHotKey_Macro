#Requires AutoHotkey v2.0
SendMode "Event"
SetKeyDelay 2, 2  ; 按鍵間隔 3ms、按下持續 3ms

isRunning := false

; 按 F9 開始循環，再按一次 F9 立即停止
F9:: {
    global isRunning
    isRunning := !isRunning
    if isRunning {
        SetTimer(DoCombo, 1)  ; 每輪結束後間隔 1ms 執行下一輪
        ToolTip("連切：開啟")
    } else {
        SetTimer(DoCombo, 0)
        ToolTip("連切：停止")
    }
    SetTimer(() => ToolTip(), -1000)  ; 1 秒後自動隱藏提示
}

DoCombo() {
    global isRunning
    if !isRunning
        return
    ;Click           ; 原地左鍵點擊，不移動游標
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