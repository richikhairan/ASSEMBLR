org 100h                         ; Menentukan alamat awal program COM pada offset 100h.

; Catatan: logika perulangan asli memerlukan X minimal 2.
; Untuk X = 0 atau 1, CX dapat berputar sangat banyak kali.
; Hasil hanya ditampilkan dari AX (16-bit); X >= 8 menyebabkan overflow.
; Input pertama mengandalkan AH = 00h tanpa pengaturan eksplisit.
; Input hanya menerima satu karakter digit; belum ada validasi.

; f(x) = 4^x * 2

; ---Input---
int 16h                          ; Membaca keyboard melalui BIOS jika AH = 00h; ASCII masuk ke AL.

mov ah, 02h                      ; Memilih fungsi DOS 02h untuk menampilkan satu karakter.
mov dl, al                       ; Menyalin kode ASCII karakter input dari AL ke DL.
int 21h                          ; Menampilkan karakter ASCII yang tersimpan pada DL.

sub al, 30h                      ; Mengubah karakter ASCII digit menjadi nilai angka (0-9).
mov bx, ax                       ; Menyalin AX ke BX untuk menyimpan salinan nilai input.
mov ah, 0                        ; Mengosongkan AH agar AX hanya berisi nilai input pada AL.
mov bh, 0                        ; Mengosongkan BH agar BX hanya berisi nilai pada BL.

; ---Proses---
mov cx, ax                       ; Menyalin nilai X ke CX sebagai penghitung perkalian berulang.
dec cx                           ; Mengurangi CX satu kali karena AX akan diawali dengan 4.
mov ax, 4                        ; Mengisi AX dengan 4 sebagai nilai awal perpangkatan.
mov bx, 4                        ; Mengisi BX dengan 4 sebagai faktor pengali.
multiplyLoop:                    ; Label awal perulangan untuk menghitung 4 pangkat X.
    mul bx                       ; Mengalikan AX dengan BX (4); hasil lengkap disimpan pada DX:AX.
    loop multiplyLoop            ; Mengurangi CX dan mengulang jika CX belum 0; perlu X minimal 2.

mov bx, 2                        ; Mengisi BX dengan 2 sebagai faktor pengali akhir.
mul bx                           ; Mengalikan AX dengan 2 untuk memperoleh 4 pangkat X dikali 2.

; ---Output---
; nilai disimpan di ax
mov bx, 10                       ; Mengisi BX dengan 10 sebagai pembagi saat memisahkan digit.

mov cx, 0                        ; Mengosongkan CX sebagai penghitung jumlah digit hasil.
convertNumber:                   ; Label awal perulangan untuk memisahkan digit hasil.
mov dx, 0                        ; Mengosongkan DX agar pembagian menggunakan nilai AX saja.
div bx                           ; Membagi DX:AX dengan BX; hasil bagi di AX, sisa di DX.
push dx                          ; Menyimpan sisa pembagian (satu digit) ke dalam stack.

inc cx                           ; Menambahkan CX sebanyak 1 untuk menghitung jumlah digit.

cmp ax, 0                        ; Membandingkan hasil bagi pada AX dengan angka 0.
je displayNumber                 ; Melompat ke displayNumber jika AX bernilai 0.

jmp convertNumber                ; Mengulang pembagian selama masih ada digit tersisa.

displayNumber:                   ; Label awal proses pengambilan dan penampilan digit.
    mov ah, 02h                  ; Memilih fungsi DOS 02h untuk menampilkan satu karakter.
    pop dx                       ; Mengambil digit teratas dari stack ke DX (urutan LIFO).
    add dx, 30h                  ; Mengubah nilai numerik digit menjadi kode ASCII.
    int 21h                      ; Menampilkan karakter ASCII yang tersimpan pada DL.
    loop displayNumber           ; Mengurangi CX sebanyak 1; mengulang jika CX belum 0.

ret                              ; Mengambil alamat kembali dari stack; pada COM dapat mengakhiri program.
