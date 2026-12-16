org 100h                         ; Menentukan alamat awal program COM pada offset 100h.

; Rumus berdasarkan instruksi program: f(x) = (x - 3) * 10.
; Catatan: MUL/DIV memakai bilangan unsigned; X < 3 tidak ditampilkan
; sebagai hasil negatif yang semestinya.
; Input pertama mengandalkan AH = 00h tanpa pengaturan eksplisit.
; Input hanya menerima satu karakter digit; belum ada validasi.

; f(x) = (x - 3) * 10

; ---Input---
int 16h                          ; Membaca keyboard melalui BIOS jika AH = 00h; ASCII masuk ke AL.

mov ah, 02h                      ; Memilih fungsi DOS 02h untuk menampilkan satu karakter.
mov dl, al                       ; Menyalin kode ASCII karakter input dari AL ke DL.
int 21h                          ; Menampilkan karakter ASCII yang tersimpan pada DL.

sub al, 30h                      ; Mengubah karakter ASCII digit menjadi nilai angka (0-9).
mov ah, 0                        ; Mengosongkan AH agar AX hanya berisi nilai input pada AL.

; ---Proses---
sub ax, 3                        ; Mengurangi nilai X pada AX dengan 3 sehingga menjadi X - 3.
mov bx, 10                       ; Mengisi BX dengan 10 sebagai faktor pengali dalam rumus.
mul bx                           ; Mengalikan AX dengan BX; hasil DX:AX mewakili (X - 3) * 10 jika X >= 3.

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
