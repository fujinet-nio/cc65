; Dominic Beesley, 2005
; Mark Fisher, 2026
; Based on code by Ullrich von Bassewitz, 07.08.1998
;
; unsigned char __fastcall__ revers (unsigned char onoff);
;
        .include "bbc.inc"

        .export  _revers
        .export  bbc_revflag
        .import  _textcolor
        .import  _bgcolor
        .import  setcolors

;       Reverse video swaps the text and background colours, which
;       setcolors does using the values kept by _textcolor and _bgcolor.

_revers:
        cmp     #0
        beq     zero
        lda     #255
zero:
        ldx     bbc_revflag
        sta     bbc_revflag

        jsr     setcolors

        txa
        rts

        .data

bbc_revflag:
        .byte   0
