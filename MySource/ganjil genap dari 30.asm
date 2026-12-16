
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

jmp mulai

n db 30

mulai:
    ; Menampilkan tulisan GANJIL
    mov dx, offset pesan_ganjil
    mov ah, 09h
    int 21h

    ; Mulai angka ganjil dari 1
    mov bl, 1

ulang_ganjil:
    mov al, bl
    call cetak_angka

    ; Cetak spasi
    mov dl, ' '
    mov ah, 02h
    int 21h

    ; Tambah 2 untuk angka ganjil
    add bl, 2

    cmp bl, n
    jbe ulang_ganjil

    ; Pindah baris
    mov dl, 13
    mov ah, 02h
    int 21h

    mov dl, 10
    mov ah, 02h
    int 21h

    ; Menampilkan tulisan GENAP
    mov dx, offset pesan_genap
    mov ah, 09h
    int 21h

    ; Mulai angka genap dari 2
    mov bl, 2

ulang_genap:
    mov al, bl
    call cetak_angka

    ; Cetak spasi
    mov dl, ' '
    mov ah, 02h
    int 21h

    ; Tambah 2 untuk angka genap
    add bl, 2

    cmp bl, n
    jbe ulang_genap

    ; Selesai
    mov ax, 4c00h
    int 21h


; Prosedur mencetak angka 0-99
cetak_angka proc
    push ax
    push bx
    push dx

    mov ah, 0
    mov dl, 10
    div dl

    ; AL = puluhan
    ; AH = satuan
    mov bh, ah

    cmp al, 0
    je satuan

    add al, 30h
    mov dl, al
    mov ah, 02h
    int 21h

satuan:
    mov dl, bh
    add dl, 30h
    mov ah, 02h
    int 21h

    pop dx
    pop bx
    pop ax
    ret
cetak_angka endp

pesan_ganjil db 'GANJIL: $'
pesan_genap db 'GENAP : $'


ret




