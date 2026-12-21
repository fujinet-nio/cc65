; Mark Fisher, 2026
;
; char cpeekc (void);
; Read the character at the cursor position.

        .export         _cpeekc

        .import         OSBYTE
        .include        "bbc.inc"

_cpeekc:
        lda     #osbyte_SCREEN_CHAR
        jsr     OSBYTE
        txa
        ldx     #0
        rts
