.model small
.stack 100h

.data
    titleMsg db 13,10,'SMART CLIMATE CONTROL SYSTEM',13,10,'$'
    menuMsg db 13,10,'1. AUTO MODE ON',13,10
            db '2. AUTO MODE OFF',13,10
            db '3. MANUAL MODE ON',13,10
            db '4. MANUAL MODE OFF',13,10
            db '5. EXIT SYSTEM',13,10
            db 'Select Option: $'

    tempMsg db 13,10,'Enter temperature (00-80): $'
    manualMsg db 13,10,'F=Fan ON, H=Heater ON, O=OFF: $'
    fanOnMsg db 13,10,'Fan: ON$'
    fanOffMsg db 13,10,'Fan: OFF$'
    heatOnMsg db 13,10,'Heater: ON$'
    heatOffMsg db 13,10,'Heater: OFF$'
    safeMsg db 13,10,'OVERHEAT! Heater OFF, Fan ON$'
    faultMsg db 13,10,'SENSOR FAULT! SYSTEM OFF$'
    offMsg db 13,10,'ALL SYSTEMS OFF$'
    waitMsg db 13,10,'Press any key...$'
    exitMsg db 13,10,'System Closed.$'

    temp db 0
    fan db 0
    heater db 0
    choice db 0
    command db 0

.code

; ==================================================
; MAIN MENU (Mode Chunna)
; User yahan se mode select karta hai
; ==================================================
main proc
    mov ax,@data
    mov ds,ax

menu:
    call clearScreen

    ; Main menu display karna
    lea dx,titleMsg
    call printText
    lea dx,menuMsg
    call printText

    ; User ki choice lena
    mov ah,01h
    int 21h
    mov choice,al

    cmp al,'1'
    je autoMode
    cmp al,'2'
    je autoOff
    cmp al,'3'
    je manualMode
    cmp al,'4'
    je manualOff
    cmp al,'5'
    je exitSystem
    jmp menu

; ==================================================
; MODULE 2: AUTOMATIC CONTROL MODULE
; Temperature ke hisab se system khud fan aur heater chalata hai
; ==================================================
autoMode:
    call clearScreen

    ; Temperature input lena
    call getTemp

    ; --- MODULE 7: FAULT DETECTION (check) ---
    ; Sensor fault check karna
    cmp temp,80
    ja sensorError

    ; --- MODULE 6: SAFETY & OVERHEAT PROTECTION (check) ---
    ; Overheat par heater band aur fan ON
    cmp temp,50
    jae overHeat

    ; --- MODULE 4: FAN CONTROL (auto) ---
    ; Shuru mein fan band rakhna
    mov fan,0

    ; 35 ya zyada temperature par fan ON
    cmp temp,35
    jb heaterCheck
    mov fan,1

; ==================================================
; MODULE 5: HEATER CONTROL MODULE (auto)
; 20 se kam par ON, 25 se upar OFF
; ==================================================
heaterCheck:
    ; 20 se kam par heater ON
    cmp temp,20
    jb heaterStart

    ; 25 se zyada par heater OFF
    cmp temp,25
    ja heaterStop

    ; 20-25 ke darmiyan heater ki previous state
    jmp displayStatus

heaterStart:
    mov heater,1
    jmp displayStatus

heaterStop:
    mov heater,0
    jmp displayStatus

; ==================================================
; MODULE 6: SAFETY & OVERHEAT PROTECTION MODULE
; Zyada garmi par heater band aur fan chalu
; ==================================================
overHeat:
    mov heater,0
    mov fan,1
    lea dx,safeMsg
    call printText
    jmp displayStatus

; ==================================================
; MODULE 7: FAULT DETECTION MODULE
; Ghalat reading (80 se upar) par sab kuch band
; ==================================================
sensorError:
    mov heater,0
    mov fan,0
    lea dx,faultMsg
    call printText
    jmp displayStatus

; ==================================================
; MODULE 2: AUTOMATIC CONTROL MODULE (Auto OFF)
; Auto mode band karne par fan aur heater OFF
; ==================================================
autoOff:
    ; Auto mode OFF karne par dono devices band
    mov fan,0
    mov heater,0
    lea dx,offMsg
    call printText
    jmp pauseScreen

; ==================================================
; MODULE 3: MANUAL CONTROL MODULE
; User khud fan ya heater control karta hai
; ==================================================
manualMode:
    call clearScreen
    call getTemp

    ; Manual mode mein bhi safety check
    cmp temp,80
    ja sensorError
    cmp temp,50
    jae overHeat

    lea dx,manualMsg
    call printText

    mov ah,01h
    int 21h
    mov command,al

    ; Fan ko control karna
    cmp al,'F'
    je setFan
    cmp al,'f'
    je setFan

    ; Heater ko control karna
    cmp al,'H'
    je setHeater
    cmp al,'h'
    je setHeater

    ; Dono devices OFF
    cmp al,'O'
    je manualTurnOff
    cmp al,'o'
    je manualTurnOff
    jmp pauseScreen

; ==================================================
; MODULE 4: FAN CONTROL MODULE (manual)
; User ke command par fan ON aur heater OFF
; ==================================================
setFan:
    mov fan,1
    mov heater,0
    jmp displayStatus

; ==================================================
; MODULE 5: HEATER CONTROL MODULE (manual)
; User ke command par heater ON aur fan OFF
; ==================================================
setHeater:
    mov heater,1
    mov fan,0
    jmp displayStatus

; ==================================================
; MODULE 3: MANUAL CONTROL MODULE (All OFF / Manual OFF)
; Manual mein sab devices band karna
; ==================================================
manualTurnOff:
    mov fan,0
    mov heater,0
    jmp displayStatus

manualOff:
    ; Manual mode OFF
    mov fan,0
    mov heater,0
    lea dx,offMsg
    call printText
    jmp pauseScreen

; ==================================================
; MODULE 8: SYSTEM STATUS & DISPLAY MODULE
; Fan aur heater ki halat screen par dikhana
; ==================================================
displayStatus:
    ; Fan ki current condition show karna
    cmp fan,1
    jne showFanOff
    lea dx,fanOnMsg
    call printText
    jmp showHeater

showFanOff:
    lea dx,fanOffMsg
    call printText

showHeater:
    ; Heater ki current condition show karna
    cmp heater,1
    jne showHeatOff
    lea dx,heatOnMsg
    call printText
    jmp pauseScreen

showHeatOff:
    lea dx,heatOffMsg
    call printText
    jmp pauseScreen

pauseScreen:
    ; Agle menu se pehle key press ka wait
    lea dx,waitMsg
    call printText
    mov ah,08h
    int 21h
    jmp menu

; ==================================================
; SYSTEM EXIT
; Program band karna
; ==================================================
exitSystem:
    call clearScreen
    lea dx,exitMsg
    call printText
    mov ah,4ch
    int 21h

main endp

; ==================================================
; MODULE 1: TEMPERATURE SENSOR MODULE
; (keyboard input se sensor simulate hota hai)
; ==================================================
getTemp proc
    ; Temperature ke do digits input lena
    lea dx,tempMsg
    call printText

    ; First digit (tens) - sirf '0'-'9' allowed
    mov ah,01h
    int 21h
    cmp al,'0'
    jb badInput
    cmp al,'9'
    ja badInput
    sub al,'0'
    mov bl,10
    mul bl
    mov bl,al

    ; Second digit (ones) - sirf '0'-'9' allowed
    mov ah,01h
    int 21h
    cmp al,'0'
    jb badInput
    cmp al,'9'
    ja badInput
    sub al,'0'
    add al,bl
    mov temp,al
    ret

badInput:
    ; Invalid key = ghalat sensor reading (255 > 80 => SENSOR FAULT)
    mov temp,255
    ret
getTemp endp

; ==================================================
; MODULE 8: SYSTEM STATUS & DISPLAY (helper procedures)
; Text print karne aur screen saaf karne wale procedures
; ==================================================
printText proc
    ; DOS function se text print karna
    mov ah,09h
    int 21h
    ret
printText endp

clearScreen proc
    ; Screen clear karna aur cursor home par lana
    mov ax,0600h
    mov bh,02h
    mov cx,0000h
    mov dx,184Fh
    int 10h

    mov ah,02h
    mov bh,00h
    mov dx,0000h
    int 10h
    ret
clearScreen endp

end main
