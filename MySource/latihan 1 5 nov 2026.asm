
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

; Memasukkan nilai ke register
mov al, 5
mov bl, 8

; Menambahkan nilai pertama sebanyak 1
inc al

; Menampilkan hasil pertama
mov dl, al
add dl, 30h
mov ah, 02h
int 21h

; Pindah ke baris baru
mov dl, 13
mov ah, 02h
int 21h

mov dl, 10
mov ah, 02h
int 21h

; Mengurangi nilai kedua sebanyak 1
dec bl

; Menampilkan hasil kedua
mov dl, bl
add dl, 30h
mov ah, 02h
int 21h

; Mengakhiri program
mov ax, 4c00h
int 21h

ret




