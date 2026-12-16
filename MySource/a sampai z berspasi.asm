
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt


org 100h

mov cx, 26       
mov bl, 'Z'      

ULANGLAH:
    
    mov dl, bl
    mov ah, 02h
    int 21h

    
    mov dl, ' '
    mov ah, 02h
    int 21h

    
    dec bl

    
    loop ULANGLAH

mov ax, 4ch
int 21h

ret