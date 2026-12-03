 [org 0x7c00]
[bits 16]

    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7c00

    mov ah, 0x0e
    mov si, msg_welcome

print_string:
    lodsb
    cmp al, 0
    je boot_halt
    int 0x10
    jmp print_string

boot_halt:
    cli
    hlt
    jmp boot_halt

msg_welcome:
    db 'Welcome to PrimalOS!', 0

times 510-($-$$) db 0
dw 0xaa55
