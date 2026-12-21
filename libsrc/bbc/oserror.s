; Dominic Beesley, 2005
; Mark Fisher, 2026
;
; int __fastcall__ __osmaperrno (unsigned char oserror);
; /* Map a MOS/DFS error number into a system independent code */

        .export         ___osmaperrno

        .include        "errno.inc"

___osmaperrno:
        ldx     #ErrTabSize
:       cmp     ErrTab-2,x      ; Search for the error code
        beq     :+              ; Jump if found
        dex
        dex
        bne     :-              ; Next entry

        ; Code not found, return EUNKNOWN
        lda     #<EUNKNOWN
        ldx     #>EUNKNOWN
        rts

        ; Found the code
:       lda     ErrTab-1,x
        ldx     #>$0000
        rts

        .rodata

; Standard DFS error numbers
ErrTab: .byte   $BE, ENOSPC     ; Cat full
        .byte   $C0, EMFILE     ; Too many open files
        .byte   $C1, EACCES     ; Read only
        .byte   $C2, EBUSY      ; Open
        .byte   $C3, EACCES     ; Locked
        .byte   $C4, EEXIST     ; Exists
        .byte   $C6, ENOSPC     ; Disc full
        .byte   $CC, EINVAL     ; Bad name
        .byte   $D6, ENOENT     ; Not found
        .byte   $DE, EBADF      ; Channel

ErrTabSize = * - ErrTab
