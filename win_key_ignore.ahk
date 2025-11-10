#NoEnv
#SingleInstance force
SendMode Input
#InstallKeybdHook
#MaxHotkeysPerInterval 200

; Variable um zu tracken ob gerade eine Raute oder Apostroph gedrückt wurde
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

; Fange den Apostroph ab
$'::
    ; Sende den Apostroph
    SendRaw, '
    ; Aktiviere Blocking
    isBlocking := true
    ; Timer um Blocking nach 100ms zu deaktivieren
    SetTimer, StopBlocking, -100
    return

; Fange die 5-Taste ab (sendet automatisch ein 'r')
$5::
    ; Sende nur die 5
    SendRaw, 5
    ; Aktiviere Blocking
    isBlocking := true
    ; Timer um Blocking nach 100ms zu deaktivieren
    SetTimer, StopBlocking, -100
    return

; Fange die 6-Taste ab (sendet automatisch ein 'u')
$6::
    ; Sende nur die 6
    SendRaw, 6
    ; Aktiviere Blocking
    isBlocking := true
    ; Timer um Blocking nach 100ms zu deaktivieren
    SetTimer, StopBlocking, -100
    return

; Fange die %-Taste ab (Shift+5, sendet automatisch ein 'R')
$%::
    ; Sende nur das %
    Send, `%
    ; Aktiviere Blocking
    isBlocking := true
    ; Timer um Blocking nach 100ms zu deaktivieren
    SetTimer, StopBlocking, -100
    return

; Fange die ?-Taste ab (Shift+ß, sendet automatisch ein 'P')
$?::
    ; Sende nur das ?
    SendRaw, ?
    ; Aktiviere Blocking
    isBlocking := true
    ; Timer um Blocking nach 100ms zu deaktivieren
    SetTimer, StopBlocking, -100
    return

; Fange das ß ab (WIP, geht noch nicht)
$sc027::
    ; Sende nur das ß mit Unicode
    Send, {U+00DF}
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
    *Up::return
    *Down::return
    *Left::return
    *Right::return
    *Home::return
    *End::return
    *PgUp::return
    *PgDn::return
    *Enter::return
    *Backspace::return
    *Delete::return
    *Space::return
    *Tab::return
    *Escape::return
    *a::return
    *b::return
    *c::return
    *d::return
    *e::return
    *f::return
    *g::return
    *h::return
    *i::return
    *j::return
    *k::return
    *l::return
    *m::return
    *n::return
    *o::return
    *p::return
    *q::return
    *r::return
    *s::return
    *t::return
    *u::return
    *v::return
    *w::return
    *x::return
    *y::return
    *z::return
    *0::return
    *1::return
    *2::return
    *3::return
    *4::return
    *5::return
    *6::return
    *7::return
    *8::return
    *9::return
    *-::return
    *=::return
    *[::return
    *]::return
    *\::return
    *`;::return
    *,::return
    *.::return
    */::return
    *`::return
#If