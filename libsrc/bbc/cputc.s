; Dominic Beesley, 2005
; Mark Fisher, 2026
;
; void cputcxy (unsigned char x, unsigned char y, char c);
; void cputc (char c);

        .export         _cputcxy, _cputc, putchar
        .import         popa, _gotoxy
        .import         OSWRCH, OSNEWL

_cputcxy:
        pha                     ; Save C
        jsr     popa            ; Get Y
        jsr     _gotoxy         ; Set cursor, drop x
        pla                     ; Restore C

_cputc:
        jmp     OSWRCH

putchar:
        cmp     #$a
        beq     nl
        jmp     OSWRCH
nl:     jmp     OSNEWL
