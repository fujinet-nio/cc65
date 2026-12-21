; Mark Fisher, 2026
;
; unsigned char __fastcall__ _sysrename (const char* oldname,
;                                        const char* newname);
;
; Returns 0, or a MOS error number. The MOS has no call to rename a file, so
; the *RENAME command of the current filing system is used.

        .export         __sysrename

        .import         popax
        .import         bbc_cmdinit, bbc_cmdappend, bbc_cmdspace, bbc_oscli
        .importzp       ptr3, ptr4

EBADNAME        = $CC                   ; MOS "Bad name"

__sysrename:
        sta     ptr4                    ; new name
        stx     ptr4 + 1
        jsr     popax
        sta     ptr3                    ; old name
        stx     ptr3 + 1

        lda     #<rename
        ldx     #>rename
        jsr     bbc_cmdinit
        bcs     @badname
        lda     ptr3
        ldx     ptr3 + 1
        jsr     bbc_cmdappend
        bcs     @badname
        jsr     bbc_cmdspace
        bcs     @badname
        lda     ptr4
        ldx     ptr4 + 1
        jsr     bbc_cmdappend
        bcs     @badname
        jmp     bbc_oscli

@badname:
        lda     #EBADNAME
        rts

        .rodata

rename: .asciiz "RENAME "
