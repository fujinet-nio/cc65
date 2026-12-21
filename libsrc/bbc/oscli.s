; Mark Fisher, 2026
;
; Command line helper for the functions that are implemented with a MOS
; command (rename, chdir, exec) or that need a CR terminated file name
; (remove).
;
; The command is built in a private buffer with bbc_cmdinit, bbc_cmdappend and
; bbc_cmdspace, and is then run with bbc_oscli, or terminated with
; bbc_cmdterm.

        .export         bbc_cmdbuf
        .export         bbc_cmdinit, bbc_cmdappend, bbc_cmdspace, bbc_cmdterm
        .export         bbc_oscli, bbc_brkerror

        .import         _bbc_set_brk_ret, _bbc_disarm_brk_ret
        .importzp       ptr1

        .import         OSCLI

ERR_MSG_PTR     = $FD
CMD_MAX         = 250                   ; leaves room for a space and the CR
EBADNAME        = $CC                   ; MOS "Bad name"

        .bss

bbc_cmdbuf:     .res    256
cmdpos:         .res    1

        .code

; void bbc_cmdinit (const char* s)
; Start a new command with the string in A/X. Returns C set if it is too long.
bbc_cmdinit:
        ldy     #0
        sty     cmdpos
                                        ; fall through

; void bbc_cmdappend (const char* s)
; Append the string in A/X. Returns C set if there is no room.
bbc_cmdappend:
        sta     ptr1
        stx     ptr1 + 1
        ldy     #0
        ldx     cmdpos
@loop:  lda     (ptr1),y
        beq     @done
        cpx     #CMD_MAX
        bcs     @full
        sta     bbc_cmdbuf,x
        inx
        iny
        bne     @loop
@done:  stx     cmdpos
        clc
        rts
@full:  stx     cmdpos
        rts                             ; C is set

; Append a space. Returns C set if there is no room.
bbc_cmdspace:
        ldx     cmdpos
        cpx     #CMD_MAX
        bcs     @full
        lda     #' '
        sta     bbc_cmdbuf,x
        inc     cmdpos
        clc
@full:  rts

; Terminate the command with a CR
bbc_cmdterm:
        ldx     cmdpos
        lda     #$0D
        sta     bbc_cmdbuf,x
        rts

; unsigned char bbc_oscli (void)
; Run the command. Returns 0, or the MOS error number if the command raised an
; error.
bbc_oscli:
        jsr     bbc_cmdterm
        jsr     _bbc_set_brk_ret
        bne     bbc_brkerror            ; returned here from the BRK handler
        ldx     #<bbc_cmdbuf
        ldy     #>bbc_cmdbuf
        jsr     OSCLI
        jsr     _bbc_disarm_brk_ret
        lda     #0
        rts

; unsigned char bbc_brkerror (void)
; Return the (non-zero) number of the error that is being handled.
bbc_brkerror:
        ldy     #0
        lda     (ERR_MSG_PTR),y
        bne     @ret
        lda     #$FF
@ret:   rts
