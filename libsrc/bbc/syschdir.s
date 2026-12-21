; Mark Fisher, 2026
;
; unsigned char __fastcall__ _syschdir (const char* name);
;
; Returns 0, or a MOS error number. The directory is selected with the *DIR
; command of the current filing system.

        .export         __syschdir

        .import         bbc_cmdinit, bbc_cmdappend, bbc_oscli
        .importzp       ptr3

EBADNAME        = $CC                   ; MOS "Bad name"

__syschdir:
        sta     ptr3
        stx     ptr3 + 1

        lda     #<dir
        ldx     #>dir
        jsr     bbc_cmdinit
        bcs     @badname
        lda     ptr3
        ldx     ptr3 + 1
        jsr     bbc_cmdappend
        bcs     @badname
        jmp     bbc_oscli

@badname:
        lda     #EBADNAME
        rts

        .rodata

dir:    .asciiz "DIR "
