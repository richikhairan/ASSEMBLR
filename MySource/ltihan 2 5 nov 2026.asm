
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

; Menyimpan nilai pertama
mov al, 40

; Mengurangi dengan nilai kedua
sub al, 4

; Menampilkan hasil sebagai karakter ASCII
mov dl, al
mov ah, 02h
int 21h

; Mengakhiri program
mov ax, 4c00h
int 21h


ret




