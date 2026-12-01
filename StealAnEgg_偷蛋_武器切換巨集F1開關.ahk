#Requires AutoHotkey v2.0
SendMode "Event"
SetKeyDelay 2, 2  ; 按鍵間隔 2ms、按下持續 2ms

isRunning := false
isClicking := false

; 按 F1 開始武器連切循環，再按一次 F1 立即停止
F1:: {
    global isRunning
    isRunning := !isRunning
    if isRunning {
        SetTimer(DoCombo, 1)  ; 每輪結束後間隔 1ms 執行下一輪
        ToolTip("連切：開啟")
    } else {
        SetTimer(DoCombo, 0)
        ToolTip("連切：停止")
    }
    SetTimer(HideToolTip, -1000)  ; 1 秒後自動隱藏提示
}

; 按 F3 開始自動點擊滑鼠左鍵（每秒 3 次），再按一次 F3 立即停止
F3:: {
    global isClicking
    isClicking := !isClicking
    if isClicking {
        DoClick()
        SetTimer(DoClick, 333)  ; 每秒點擊 3 次（間隔約 333ms）
        ToolTip("左鍵連點：開啟（3次/秒）")
    } else {
        SetTimer(DoClick, 0)
        ToolTip("左鍵連點：停止")
    }
    SetTimer(HideToolTip, -1000)  ; 1 秒後自動隱藏提示
}

HideToolTip() {
    ToolTip()
}

DoClick() {
    global isClicking
    if !isClicking
        return
    Click  ; 原地左鍵點擊，不移動游標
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