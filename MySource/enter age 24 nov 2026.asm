
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

.data
    yourInput db "Enter your age: $"
    
.code
    
    mov ah, 09h
    mov dx, offset yourInput
    int 21h
    
    getInput:
    mov ax, 0
    int 16h
    
    mov ah, 4ch
    int 21h

ret




