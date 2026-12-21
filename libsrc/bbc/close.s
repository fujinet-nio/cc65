; Dominic Beesley, 2005
; Mark Fisher, 2026
; Based on code by Ullrich von Bassewitz, 16.11.2002
;
; int __fastcall__ close (int fd);
;
; Fails with EBADF for a descriptor that is out of range, not open, or one of
; the console descriptors (0-2), which cannot be closed.

        .export         _close
        .import         OSFIND
        .import         __fd_getflags, __fd_getchannel, __fd_release
        .import         ebadf, errout2
        .importzp       tmp1
        .include        "errno.inc"
        .include        "fdtable.inc"
;--------------------------------------------------------------------------
; _close

.proc   _close
        cpx     #0
        beq     l1
x1:     jmp     ebadf
l1:     sta     tmp1
        jsr     __fd_getflags   ; check its a good, open fd
        cmp     #$FF
        bne     l2
x2:     jmp     errout2

l2:     and     #FD_FLAG_CON    ; check its not a special
        bne     x1

        lda     tmp1
        jsr     __fd_release
        cmp     #$FF
        beq     x2

        tay
        lda     #0
        jsr     OSFIND
        rts

.endproc
