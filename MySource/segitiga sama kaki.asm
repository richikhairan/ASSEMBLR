;segitiga sama kaki 


org 100h               

N EQU 5 ;program ini dapat menghasilkan output valid jika [3 <= N <= 9, N ganjil]                

mulai:                 
    mov cl, 1         

baris:                 
    call cetak_baris   

    add cl, 2          
    cmp cl, N          
    jbe baris          

    mov ax, 4C00h      
    int 21h            

cetak_baris:           
    mov bl, N          
    sub bl, cl ;N - cl         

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
    mov ah, 02h        
    mov dl, 0Dh        
    int 21h            

    mov dl, 0Ah        
    int 21h            

ret                





