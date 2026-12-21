; Mark Fisher, 2026
;
; int __fastcall__ exec (const char* progname, const char* cmdline);
;
; Runs the program with the MOS *RUN command. The program replaces this one,
; so this function only returns if the program could not be run. If the
; program returns to the MOS, the exit code is 0.

        .export         _exec

        .import         _exit
        .import         popax
        .import         ___mappederrno
        .import         bbc_cmdinit, bbc_cmdappend, bbc_cmdspace, bbc_oscli
        .importzp       ptr3, ptr4

EBADNAME        = $CC                   ; MOS "Bad name"

_exec:
        sta     ptr4                    ; command line
        stx     ptr4 + 1
        jsr     popax
        sta     ptr3                    ; program name
        stx     ptr3 + 1

        lda     #<run
        ldx     #>run
        jsr     bbc_cmdinit
        bcs     @badname
        lda     ptr3
        ldx     ptr3 + 1
        jsr     bbc_cmdappend
        bcs     @badname

        lda     ptr4 + 1                ; no command line?
        beq     @run
        ldy     #0
        lda     (ptr4),y
        beq     @run
        jsr     bbc_cmdspace
        bcs     @badname
        lda     ptr4
        ldx     ptr4 + 1
        jsr     bbc_cmdappend
        bcs     @badname

@run:   jsr     bbc_oscli
        bne     @error
        lda     #0                      ; the program returned to the MOS
        jmp     _exit

@error: jmp     ___mappederrno          ; set errno, return -1

@badname:
        lda     #EBADNAME
        jmp     ___mappederrno

        .rodata

run:    .asciiz "RUN "
