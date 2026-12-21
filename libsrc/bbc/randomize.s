; Mark Fisher, 2026
;
; void __randomize (void);
; /* Initialize the random number generator */

        .export         ___randomize
        .import         _srand
        .import         _clock

___randomize:
        jsr     _clock          ; Seed from the MOS centisecond clock
        jmp     _srand
