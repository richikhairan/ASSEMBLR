
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

.CODE
    MOV CX, 26
    MOV DL, 'a'
    
ULANG:
    MOV AH, 02h
    int 21h
    
    
    inc DL
    LOOP ULANG 
    
    MOV AH, 4ch
    int 21h

ret     



;.CODE
;    MOV CX, 26
;    MOV DL, 'z'
;    
;ULANG:
;    MOV AH, 02h
;    int 21h
;    
;    
;    dec DL
;    LOOP ULANG 
;    
;    MOV AH, 4ch
;    int 21h
;
;ret




