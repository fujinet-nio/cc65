; Dominic Beesley, 2005
; Mark Fisher, 2026
;
; unsigned char wherey (void);

        .export  _wherey

        .import         VDU_WKSP
        .include        "bbc.inc"

_wherey:
        lda     VDU_WKSP + VDUVAR_TEXT_CURSOR_XY + 1
        ldx     #0
        rts
