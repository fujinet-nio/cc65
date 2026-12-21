; Dominic Beesley, 2005
; Mark Fisher, 2026
;
; void gotox (unsigned char x);

        .import         OSWRCH, VDU_WKSP
        .include        "bbc.inc"
        .export         gotox
        .export         _gotox
        .import         _gotoxy
        .import         _wherey

gotox:
_gotox:
        pha
        lda     #31
        jsr     OSWRCH
        pla
        jsr     OSWRCH
        lda     VDU_WKSP + VDUVAR_TEXT_CURSOR_XY + 1
        jmp     OSWRCH
