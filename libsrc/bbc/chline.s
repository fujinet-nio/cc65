; Dominic Beesley, 2005
; Mark Fisher, 2026
;
; void chlinexy (unsigned char x, unsigned char y, unsigned char length);
; void chline (unsigned char length);

        .export         _chlinexy, _chline
        .import         popa, _gotoxy

        .import         OSWRCH

_chlinexy:
        pha                     ; Save the length
        jsr     popa            ; Get y
        jsr     _gotoxy         ; Call this one, will pop params
        pla                     ; Restore the length and run into _chline

_chline:
        cmp     #0              ; Is the length zero?
        beq     L9              ; Jump if done
        tax
        lda     #95             ; emdash
L1:     jsr     OSWRCH          ; Direct output
        dex
        bne     L1
L9:     rts
