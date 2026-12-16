
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

.data
    angka1 db 2
    angka2 db 3
    hasil db ?
    
    
.code

    ;mov ax, @data
    ;mov dx, ax
    
    ;mov al, [angka1]
    ;mov bl, [angka2]
    ;add al, bl
    
    ;mov [hasil], al
    
    ;mov ah, 02h
    ;mov dl, [hasil]
    
    ;add dl, 30h
   
    ;int 21h
     
     
    mov ax, @data
    mov dx, ax
    
    mov si, offset angka1
    mov al, [si]
    
    mov di, offset angka2
    mov bl, [di]
    
    add al, bl
    mov [hasil], al
    
    mov ah, 02h
    mov dl, [hasil]
    add dl, 30h
    int 21h
    
    
    
    
    
    
    ret




