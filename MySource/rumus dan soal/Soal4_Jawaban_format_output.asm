org 100h                         ; Menentukan alamat awal program COM pada offset 100h.

; Rumus: f(x,y) = x * (y + 6).
; Program membaca X dan Y masing-masing sebagai satu digit.
; Kedua input menggunakan fungsi BIOS AH = 00h.
; Input hanya menerima satu karakter digit; belum ada validasi.

; ---Input---
; input variabel x
mov ah, 00h                      ; Memilih fungsi BIOS untuk membaca input X.
int 16h                          ; Membaca input X melalui BIOS (AH = 00h); ASCII masuk ke AL.

mov ah, 02h                      ; Memilih fungsi DOS 02h untuk menampilkan satu karakter.
mov dl, al                       ; Menyalin kode ASCII karakter input dari AL ke DL.
int 21h                          ; Menampilkan karakter ASCII yang tersimpan pada DL.

sub al, 30h                      ; Mengubah karakter ASCII digit menjadi nilai angka (0-9).
mov ah, 0                        ; Mengosongkan AH agar AX hanya berisi nilai input pada AL.
mov bh, 0                        ; Mengosongkan BH; tidak diperlukan untuk menyimpan X pada AX.
push ax                          ; Menyimpan nilai numerik X dari AX ke dalam stack.

; ---Pemisah input X dan Y---
mov ah, 02h                      ; Memilih fungsi DOS untuk menampilkan karakter.
mov dl, 2Ch                      ; Memasukkan kode ASCII tanda koma.
int 21h                          ; Menampilkan tanda koma.
mov dl, 20h                      ; Memasukkan kode ASCII spasi.
int 21h                          ; Menampilkan spasi setelah koma.

; input variabel y
mov ah, 00h                      ; Memilih kembali fungsi BIOS untuk membaca input Y.
int 16h                          ; Membaca input Y melalui BIOS (AH = 00h); ASCII masuk ke AL.

mov ah, 02h                      ; Memilih fungsi DOS 02h untuk menampilkan satu karakter.
mov dl, al                       ; Menyalin kode ASCII karakter input dari AL ke DL.
int 21h                          ; Menampilkan karakter ASCII yang tersimpan pada DL.

sub al, 30h                      ; Mengubah karakter ASCII digit menjadi nilai angka (0-9).
mov ah, 0                        ; Mengosongkan AH agar AX hanya berisi nilai input pada AL.
mov bh, 0                        ; Mengosongkan BH; tidak diperlukan untuk menyimpan Y pada AX.
push ax                          ; Menyimpan nilai numerik Y dari AX ke stack, di atas X.

; ---Proses---
pop bx                           ; Mengambil nilai Y dari bagian teratas stack dan menyimpannya di BX.
add bx, 6                        ; Menambahkan 6 pada BX sehingga nilainya menjadi Y + 6.

pop ax                           ; Mengambil nilai X yang tersisa dari stack dan menyimpannya di AX.
mul bx                           ; Mengalikan X pada AX dengan Y + 6 pada BX; hasil lengkap di DX:AX.

; ---Menampilkan pemisah " = "---
push ax                          ; Menyimpan hasil perhitungan AX ke stack.
mov ah, 02h                      ; Memilih fungsi DOS untuk menampilkan karakter.
mov dl, 20h                      ; Memasukkan kode ASCII spasi.
int 21h                          ; Menampilkan spasi pertama.
mov dl, 3Dh                      ; Memasukkan kode ASCII tanda sama dengan (=).
int 21h                          ; Menampilkan tanda sama dengan.
mov dl, 20h                      ; Memasukkan kode ASCII spasi.
int 21h                          ; Menampilkan spasi kedua.
pop ax                           ; Mengembalikan hasil perhitungan ke AX.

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
