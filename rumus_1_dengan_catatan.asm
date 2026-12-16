org 100h                           ; Menentukan alamat awal program COM pada offset 100h.

.data                              ; Menandai bagian deklarasi data.
    prompt db "Input nilai X: $"   ; Menyimpan teks pesan input; tanda $ menandai akhir string DOS.

.code                              ; Menandai bagian instruksi program.
    ; f(x) = x^3 + 10

    mov ah, 09h                    ; Memilih fungsi DOS 09h untuk menampilkan string.
    mov dx, offset prompt          ; Memasukkan alamat offset teks prompt ke register DX.
    int 21h                        ; Menampilkan string pada alamat DS:DX.

    mov ax, 0                      ; Mengosongkan AX sehingga AH = 00h untuk membaca keyboard.
    int 16h                        ; Menunggu input keyboard; kode ASCII tersimpan di AL, scan code di AH.

    mov ah, 02h                    ; Memilih fungsi DOS 02h untuk menampilkan satu karakter.
    mov dl, al                     ; Menyalin karakter input dari AL ke DL.
    int 21h                        ; Menampilkan karakter yang tersimpan pada DL.

    sub al, 30h                    ; Mengurangi kode ASCII dengan 30h agar menjadi angka (0-9).

    mov ah, 0                      ; Mengosongkan AH agar AX hanya berisi nilai numerik X.
    mov bx, ax                     ; Menyalin nilai X dari AX ke BX untuk mempertahankan nilai awal X.

    mul bx                         ; Mengalikan AX dengan BX (X * X); hasil disimpan di DX:AX.
    mul bx                         ; Mengalikan AX dengan BX lagi sehingga diperoleh X pangkat 3.

    add ax, 10                     ; Menambahkan 10 pada AX sehingga diperoleh X pangkat 3 + 10.

    ; kita udah tau kalau hasil rumus disimpan di ax (yaitu ah dan al digabung)

    call newline                   ; Memanggil prosedur newline untuk pindah ke baris berikutnya.

    ; output hasil akhir
    mov bx, 10                     ; Menetapkan BX = 10 sebagai pembagi untuk memisahkan digit.
    mov cx, 0                      ; Mengosongkan CX sebagai penghitung jumlah digit.

    convertNumber:                 ; Label awal perulangan untuk memisahkan digit hasil.
        mov dx, 0                  ; Mengosongkan DX sebelum pembagian DX:AX dengan BX.
        div bx                     ; Membagi DX:AX dengan BX; hasil bagi di AX, sisa di DX.
        push dx                    ; Menyimpan sisa pembagian (satu digit) ke dalam stack.

        inc cx                     ; Menambah CX sebanyak 1 karena satu digit telah disimpan.

    cmp ax, 0                      ; Membandingkan hasil bagi di AX dengan angka 0.
    je outputNumber                ; Melompat ke outputNumber jika AX sama dengan 0.

    jmp convertNumber              ; Kembali ke convertNumber jika masih ada digit yang harus dipisahkan.

    outputNumber:                  ; Label awal perulangan untuk menampilkan digit hasil.
        pop dx                     ; Mengambil digit teratas dari stack dan menyimpannya ke DX.
        add dx, 30h                ; Menambahkan 30h agar digit numerik berubah menjadi kode ASCII.
        mov ah, 02h                ; Memilih fungsi DOS 02h untuk menampilkan satu karakter.
        int 21h                    ; Menampilkan karakter ASCII yang berada di DL.
        loop outputNumber          ; Mengurangi CX sebanyak 1 dan mengulang jika CX belum 0.

    newline proc                   ; Mendeklarasikan awal prosedur newline.
        push ax                    ; Menyimpan AX ke stack agar hasil perhitungan tidak berubah.

        mov ah, 02h                ; Memilih fungsi DOS 02h untuk menampilkan karakter.
        mov dl, 0dh                ; Mengisi DL dengan 0Dh (Carriage Return) untuk kembali ke awal baris.
        int 21h                    ; Menjalankan fungsi DOS untuk mengirim karakter Carriage Return.
        mov dl, 0ah                ; Mengisi DL dengan 0Ah (Line Feed) untuk turun satu baris.
        int 21h                    ; Menjalankan fungsi DOS untuk mengirim karakter Line Feed.

        pop ax                     ; Mengembalikan nilai AX dari stack.
    newline endp                   ; Menandai akhir deklarasi prosedur newline.
ret                                ; Kembali ke alamat pemanggil dengan mengambil alamat dari stack.
