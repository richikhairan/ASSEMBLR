;segitiga siku-siku

org 100h

N EQU 9              

mulai:               
    mov cl, 1        

baris:               
    mov bl, 1        

cetak_angka:         
    mov dl, bl       
    add dl, 30h      
    mov ah, 02h      
    int 21h          

    cmp bl, cl       
    je selesai_baris 

    mov dl, ' '      
    mov ah, 02h      
    int 21h          

    inc bl          
    jmp cetak_angka  

selesai_baris:       
    call baris_baru  

    inc cl           
    cmp cl, N        
    jbe baris        

    mov ax, 4C00h    
    int 21h          

baris_baru:          
    mov ah, 02h      
    mov dl, 0Dh      
    int 21h          

    mov dl, 0Ah      
    int 21h          
ret              

