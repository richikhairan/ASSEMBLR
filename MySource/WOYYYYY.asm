
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

.data
pesan db 'Halo$'



.code
    MOV AX, @data
    MOV DS, AX
    
    MOV DX, OFFSET pesan
    MOV AH, 09h
    int 21h  
    
    MOV AH, 4ch
    int 21h
    

ret




