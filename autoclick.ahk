
#Requires AutoHotkey v2.0
#SingleInstance Force

; Configuration
X := 1960
Y := 1446
CLICK_INTERVAL := 50

running := false

F6::{
    global running, X, Y, CLICK_INTERVAL

    if running
        return

    running := true
    Send "{w down}"
    SetTimer AutoClick, CLICK_INTERVAL
    ToolTip "STARTED"
    SetTimer () => ToolTip(), -1000
}

F7::{
    global running

    running := false
    SetTimer AutoClick, 0
    Send "{w up}"
    ToolTip "STOPPED"
    SetTimer () => ToolTip(), -1000
}

F8::{
    global running

    running := false
    SetTimer AutoClick, 0
    Send "{w up}"
    ExitApp
}

AutoClick() {
    global X, Y

    Click X, Y
}

