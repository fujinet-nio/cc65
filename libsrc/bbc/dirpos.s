; Mark Fisher, 2026
;
; off_t __fastcall__ telldir (DIR* dir);
; void __fastcall__ seekdir (DIR* dir, off_t offs);
; void __fastcall__ rewinddir (DIR* dir);
;
; The directory position is the sequence number that OSGBPB keeps in the DIR
; structure (see opendir.s and readdir.s).

        .export         _telldir, _seekdir, _rewinddir

        .import         popax
        .importzp       sreg, ptr1, ptr2

SEQ     = 9                             ; offset of DIR::seq (a dword)

_telldir:
        sta     ptr1
        stx     ptr1 + 1
        ldy     #SEQ + 3
        lda     (ptr1),y
        sta     sreg + 1
        dey
        lda     (ptr1),y
        sta     sreg
        dey
        lda     (ptr1),y
        tax
        dey
        lda     (ptr1),y
        rts

_seekdir:
        sta     ptr2                    ; low word of the offset
        stx     ptr2 + 1
        jsr     popax                   ; dir
        sta     ptr1
        stx     ptr1 + 1
        ldy     #SEQ
        lda     ptr2
        sta     (ptr1),y
        iny
        lda     ptr2 + 1
        sta     (ptr1),y
        iny
        lda     sreg
        sta     (ptr1),y
        iny
        lda     sreg + 1
        sta     (ptr1),y
        rts

_rewinddir:
        sta     ptr1
        stx     ptr1 + 1
        lda     #0
        ldy     #SEQ + 3
@loop:  sta     (ptr1),y
        dey
        cpy     #SEQ - 1
        bne     @loop
        rts
