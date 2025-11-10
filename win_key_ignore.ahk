#NoEnv
#SingleInstance force
SendMode Input
#InstallKeybdHook
#MaxHotkeysPerInterval 200

; Variable um zu tracken ob gerade eine Raute gedrückt wurde
global isBlocking := false

; Fange die Raute-Taste ab (auf deutscher Tastatur meist über eine Taste)
; Wir verwenden $ um Endlosschleifen zu vermeiden
$#::
    ; Sende die Raute
    SendRaw, #
    ; Aktiviere Blocking
    isBlocking := true
    ; Timer um Blocking nach 100ms zu deaktivieren
    SetTimer, StopBlocking, -100
    return

StopBlocking:
    isBlocking := false
    return

; Nur aktiv wenn isBlocking true ist
#If isBlocking
    Up::return
    Down::return
    Left::return
    Right::return
    Home::return
    End::return
    PgUp::return
    PgDn::return
    Enter::return
    Backspace::return
    Delete::return
    Space::return
    Tab::return
    Escape::return
#If