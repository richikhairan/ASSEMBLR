org 100h

; ---Input---
; input variabel x
int 16h ; -> data key disimpan AL

mov ah, 02h
mov dl, al
int 21h ; output key yang dipencet

sub al, 30h ; -> convert dari text jadi angka
mov ah, 0
mov bh, 0
push ax ; -> simpan di stack

; input variabel y
int 16h

mov ah, 02h
mov dl, al
int 21h

sub al, 30h
mov ah, 0
mov bh, 0 ; proses yang sama seperti untuk variabel x
push ax ; -> simpan di stack

; ---Proses---
pop bx ; -> variabel y ditaruh di bx
add bx, 6 ; (y + 6)

pop ax ; -> variabel x ditaruh di ax
mul bx ; AX = [ax] * bx ->  x * (y + 6)

; ---Output---
; nilai disimpan di ax
mov bx, 10

mov cx, 0
convertNumber:
mov dx, 0 ; kosongin dx buat divide
div bx ; -> [ax] / 10 => dx:ax (AX itu nilai, DX itu remaindernya)
push dx

inc cx ; cx + 1

cmp ax, 0
je displayNumber

jmp convertNumber 

displayNumber:
    mov ah, 02h
    pop dx
    add dx, 30h
    int 21h
    loop displayNumber

ret