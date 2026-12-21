; Dominic Beesley, 2005
; Mark Fisher, 2026

    .export init_stack
        .import         OSBYTE
        .include        "bbc.inc"
    .importzp c_sp

init_stack:
        ; put the stack at the top of memory (HIMEM, below the screen)

        lda    #osbyte_READ_TOP
        jsr    OSBYTE
        tya
        sta    c_sp+1           ; Set argument stack ptr
        txa
        sta    c_sp              ; #<(__RAM_START__ + __RAM_SIZE__)

    rts
