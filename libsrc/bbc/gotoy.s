; Dominic Beesley, 2005
; Mark Fisher, 2026
;
; void __fastcall__ gotoy (unsigned char x);

        .import         OSWRCH, VDU_WKSP
        .include        "bbc.inc"
        .export         gotoy
        .export         _gotoy
        .import         _gotoxy
        .import         _wherey

gotoy:
_gotoy:
        pha
        lda     #31
        jsr     OSWRCH
        lda     VDU_WKSP + VDUVAR_TEXT_CURSOR_XY + 0
        jsr     OSWRCH
        pla
        jmp     OSWRCH
