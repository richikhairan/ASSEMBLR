;belah ketupat 


org 100h                 

jmp mulai                

pesan db 0Dh, 0Ah, 'Masukkan N (3,5,7,9): $' 
nilai_n db 0             

mulai:                   

input_n:                 
    mov ah, 09h          
    lea dx, pesan        
    int 21h              

    mov ah, 01h          
    int 21h              

    cmp al, '3'          
    jb input_n           

    cmp al, '9'          
    ja input_n           

    test al, 1           
    jz input_n           

    sub al, 30h          
    mov nilai_n, al      
    call baris_baru      

    mov cl, 1            

bagian_atas:             
    call cetak_baris     
    add cl, 2            
    cmp cl, nilai_n      
    jbe bagian_atas      

    mov cl, nilai_n      
    sub cl, 2            

bagian_bawah:            
    call cetak_baris     
    cmp cl, 1            
    je selesai           
    sub cl, 2            
    jmp bagian_bawah     

selesai:                 
    mov ax, 4C00h        
    int 21h              

cetak_baris:            
    mov bl, nilai_n      
    sub bl, cl      ;N - cl          

cetak_spasi:             
    cmp bl, 0            
    je mulai_angka       

    mov dl, ' '          
    mov ah, 02h         
    int 21h              

    dec bl               
    jmp cetak_spasi      

mulai_angka:             
    mov bl, 1            

cetak_angka:             
    mov dl, bl           
    add dl, 30h          
    mov ah, 02h          
    int 21h             

    cmp bl, cl           
    je akhir_baris       

    mov dl, ' '          
    mov ah, 02h          
    int 21h              

    inc bl              
    jmp cetak_angka      

akhir_baris:             
    call baris_baru     
    ret                  

baris_baru:             
    mov ah, 02h          
    mov dl, 0Dh          
    int 21h              

    mov dl, 0Ah          
    int 21h             

ret                  





