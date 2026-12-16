
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

.data

present db "Good morning!$"
person db "Rich%"

.code

mov ah, 09h
mov dx, offset present 
int 21h

mov ah, 02h
mov dl, 0ah
int 21h

ret




