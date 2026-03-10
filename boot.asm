[org 0x7c00]
[bits 16]
    mov ax,0
    mov ds,ax ;setting data segment register to calculate the address of the all other data with segment = 0
; in real mode since only 16 bit cpu (but ram is large) so physical address is calculated as segment*16+offset we set the offset to 0x7c00 at start
    mov si,msg 
    cld ;tell cpu to read forward
print_char:
    lodsb ;loads 1 byte from si to al and increments si by 1
    or al,al ; checking if its end of string
    jz hang
    mov ah,0x0E ; 0x0E is a function or write character
    mov bh,0 ; set page number to 0
    int 0x10 ;tells bios to see value at al and print it on screen
    jmp print_char
hang:
    jmp hang
msg db 'Hello Babu',13,10,0 ;13->0xD and 10 -> 0xA stands for new line
times 510-($-$$) db 0
db 0x55
db 0xAA