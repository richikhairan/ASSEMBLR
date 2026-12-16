
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

MOV CX, 20

ULANG:
    MOV AH, 02h
    MOV DL, 'W'
    INT 21H
    LOOP ULANG          
ret




