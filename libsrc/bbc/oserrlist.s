; Dominic Beesley, 2005
; Mark Fisher, 2026
;
; Defines the platform specific error list.
;
; The table is built as a list of entries
;
;       .byte   entrylen
;       .byte   errorcode
;       .asciiz errormsg
;
; and terminated by an entry with length zero that is returned if the
; error code could not be found.

        .export         __sys_oserrlist

;----------------------------------------------------------------------------
; Macros used to generate the list

; Regular entry
.macro  sys_oserr_entry         code, msg
        .local  Start, End
Start:  .byte   End - Start
        .byte   code
        .asciiz msg
End:
.endmacro

; Sentinel entry
.macro  sys_oserr_sentinel      msg
        .byte   0                       ; Length is always zero
        .byte   0                       ; Code is unused
        .asciiz msg
.endmacro

;----------------------------------------------------------------------------
; The error message table (standard DFS error numbers)

.rodata

__sys_oserrlist:
        sys_oserr_entry         $BE, "Cat full"
        sys_oserr_entry         $C0, "Too many open files"
        sys_oserr_entry         $C1, "Read only"
        sys_oserr_entry         $C2, "Open"
        sys_oserr_entry         $C3, "Locked"
        sys_oserr_entry         $C4, "Exists"
        sys_oserr_entry         $C6, "Disc full"
        sys_oserr_entry         $CC, "Bad name"
        sys_oserr_entry         $D6, "Not found"
        sys_oserr_entry         $DE, "Channel"
        sys_oserr_sentinel      "Unknown error"
