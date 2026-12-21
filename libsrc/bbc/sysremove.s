; Mark Fisher, 2026
;
; unsigned char __fastcall__ _sysremove (const char* name);
;
; Returns 0, or a MOS error number.

        .export         __sysremove

        .import         bbc_cmdbuf, bbc_cmdinit, bbc_cmdterm
        .import         bbc_brkerror
        .import         _bbc_set_brk_ret, _bbc_disarm_brk_ret

        .import         OSFILE

OSFILE_DELETE   = $06
ENOTFOUND       = $D6                   ; MOS "Not found"
EBADNAME        = $CC                   ; MOS "Bad name"

        .bss

block:          .res    18              ; OSFILE parameter block

        .code

__sysremove:
        jsr     bbc_cmdinit             ; the name, CR terminated
        bcs     @badname
        jsr     bbc_cmdterm

        lda     #<bbc_cmdbuf
        sta     block
        lda     #>bbc_cmdbuf
        sta     block + 1

        jsr     _bbc_set_brk_ret
        bne     @brk                    ; returned here from the BRK handler
        ldx     #<block
        ldy     #>block
        lda     #OSFILE_DELETE
        jsr     OSFILE
        pha
        jsr     _bbc_disarm_brk_ret
        pla                             ; the object type, 0 if there was none
        beq     @notfound
        lda     #0
        rts

@brk:   jmp     bbc_brkerror

@notfound:
        lda     #ENOTFOUND
        rts

@badname:
        lda     #EBADNAME
        rts
