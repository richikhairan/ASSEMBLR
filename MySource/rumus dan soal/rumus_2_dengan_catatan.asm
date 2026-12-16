org 100h                         ; Menentukan alamat awal program COM pada offset 100h.

; Rumus: f(x) = X pangkat 3 + 10.
; Catatan: input hanya satu digit dan belum ada validasi input.
; INT 16h pertama mengandalkan AH = 00h tanpa pengaturan eksplisit.

; ---Input---
int 16h                          ; Membaca input keyboard melalui BIOS jika AH = 00h; kode ASCII masuk ke AL.

mov ah, 02h                      ; Memilih fungsi DOS 02h untuk menampilkan satu karakter.
mov dl, al                       ; Menyalin karakter input dari register AL ke DL.
int 21h                          ; Menampilkan karakter ASCII yang tersimpan di DL.

sub al, 30h                      ; Mengurangi kode ASCII dengan 30h agar menjadi nilai angka 0-9.
mov bx, ax                       ; Menyalin AX ke BX untuk menyimpan salinan nilai input X.
mov ah, 0                        ; Mengosongkan AH sehingga AX hanya menyimpan nilai numerik X.
mov bh, 0                        ; Mengosongkan BH sehingga BX juga menyimpan nilai numerik X.

; ---Proses---
mul bx                           ; Mengalikan AX dengan BX (X * X); hasil lengkap disimpan di DX:AX.
mul bx                           ; Mengalikan AX dengan BX lagi untuk memperoleh X pangkat 3.

add ax, 10                       ; Menambahkan 10 pada AX untuk memperoleh X pangkat 3 + 10.

; ---Output---
; nilai disimpan di ax
mov bx, 10                       ; Mengisi BX dengan 10 sebagai pembagi untuk memisahkan digit.

mov cx, 0                        ; Mengosongkan CX sebagai penghitung jumlah digit.
convertNumber:                   ; Label awal perulangan untuk memisahkan digit hasil.
mov dx, 0                        ; Mengosongkan DX sebelum membagi DX:AX dengan BX.
div bx                           ; Membagi DX:AX dengan BX; hasil bagi di AX dan sisa di DX.
push dx                          ; Memasukkan sisa pembagian (satu digit) ke dalam stack.

inc cx                           ; Menambahkan CX sebanyak 1 karena satu digit telah disimpan.

cmp ax, 0                        ; Membandingkan hasil bagi pada AX dengan angka 0.
je displayNumber                 ; Melompat ke displayNumber jika AX bernilai 0.

jmp convertNumber                ; Mengulang pembagian untuk memisahkan digit berikutnya.

displayNumber:                   ; Label awal proses menampilkan setiap digit hasil.
    mov ah, 02h                  ; Memilih fungsi DOS 02h untuk menampilkan satu karakter.
    pop dx                       ; Mengambil digit teratas dari stack dan menyimpannya pada DX.
    add dx, 30h                  ; Menambahkan 30h untuk mengubah digit numerik menjadi ASCII.
    int 21h                      ; Menampilkan karakter ASCII yang tersimpan pada DL.
    loop displayNumber           ; Mengurangi CX sebanyak 1 dan mengulang jika CX belum 0.

ret                              ; Mengambil alamat kembali dari stack; pada COM dapat mengakhiri program.
