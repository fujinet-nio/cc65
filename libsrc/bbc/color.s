; Dominic Beesley, 2005
; Mark Fisher, 2026
;
;       unsigned char __fastcall__ xxxcolor (unsigned char color);
;       return old colour

        .export         _textcolor, _bgcolor, _bordercolor, setcolors

        .import         OSWRCH
        .include        "bbc.inc"
        .import         return1
        .importzp       tmp1
        .import         bbc_revflag

;       The colour is passed to the VDU driver, which reduces it to the range
;       of the current mode. MODE 7 colours are set with control codes, so
;       these functions have no effect there.

        .bss
oldbg:  .res 1
oldfg:  .res 1
        .code

_bgcolor:
        tax
        lda     oldbg
        pha
        stx     oldbg
        jsr     setcolors
        pla
        rts
_textcolor:
        tax
        lda     oldfg
        pha
        stx     oldfg
        jsr     setcolors
        pla
        rts

setcolors:
        lda     bbc_revflag
        bne     rev
        lda     #17
        jsr     OSWRCH
        lda     oldfg
        jsr     OSWRCH
        lda     #17
        jsr     OSWRCH
        lda     oldbg
        ora     #$80
        jsr     OSWRCH
        rts

rev:
        lda     #17
        jsr     OSWRCH
        lda     oldbg
        jsr     OSWRCH
        lda     #17
        jsr     OSWRCH
        lda     oldfg
        ora     #$80
        jsr     OSWRCH
        rts

_bordercolor:
        jsr return1
