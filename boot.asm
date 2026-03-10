[org 0x7c00]
[bits 16]
    mov ax,0
    mov ds,ax ;setting data segment register to calculate the address of the all other data with segment = 0
; in real mode since only 16 bit cpu (but ram is large) so physical address is calculated as segment*16+offset we set the offset to 0x7c00 at start
    mov si,msg
    cld
print_char:
    lodsb
    or al,al
    jz hang
    mov ah,0x0E
    mov bh,0
    int 0x10
    jmp print_char
hang:
    jmp hang
msg db 'Hello Babu',13,10,0
times 510-($-$$) db 0
db 0x55
db 0xAA