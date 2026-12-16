
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

.data

bxBesar db "bx lebih besar daripada 10$"
bxKecil db "bx lebih kecil daripada 10$"

.code
    mov bx, 6
    mov bx, 7
    
    je lebihBesar
    
    mov ah, 09h
    mov dx, offset bxKecil
    int 21h

    lebihBesar:
        mov ah, 09h
        mov dx, offset bxBesar
        int 21h
       
ret




