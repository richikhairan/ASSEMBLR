
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

mov ax, 20
mov bx, 5

mov dx, 0
div bx
    
ret




