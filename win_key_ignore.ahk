#NoEnv
#SingleInstance force
SendMode Input
#InstallKeybdHook

; Variable um zu tracken ob gerade eine Raute gedrückt wurde
global hashPressed := false
global hashTime := 0

; Fange die Raute-Taste ab (auf deutscher Tastatur meist über eine Taste)
; Wir verwenden $ um Endlosschleifen zu vermeiden
$#::
    hashPressed := true
    hashTime := A_TickCount
    SendRaw, #
    ; Blockiere für 100ms alle weiteren Eingaben
    Sleep, 100
    hashPressed := false
    return

; Blockiere alle Tasten für kurze Zeit nach Raute
Up::
Down::
Left::
Right::
Home::
End::
PgUp::
PgDn::
Enter::
Backspace::
Delete::
Space::
Tab::
Escape::
    if (hashPressed || (A_TickCount - hashTime < 100)) {
        ; Blockiere die Taste
        return
    } else {
        ; Lasse die Taste durch
        Send, {%A_ThisHotkey%}
        return
    }