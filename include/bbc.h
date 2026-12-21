#ifndef _BBC_H
#define _BBC_H

/* Check for errors */
#if !defined(__BBC__)
#  error This module may only be used when compiling for the BBC/Master Series
#endif

/* MOS entry points that may be called from C; the argument is passed in A */
void OSWRCH (char c);   /* write a character */
void OSASCI (char c);   /* write a character, with LF after CR */

/* BRK (MOS error) trapping. bbc_set_brk_ret() works like setjmp(): it returns 0
** when it has armed the trap, and 1 when it is returning because a BRK other
** than Escape happened afterwards. The trap is disarmed by that BRK, or by
** bbc_disarm_brk_ret().
*/
unsigned char bbc_set_brk_ret (void);
unsigned char bbc_set_brk_ret_debug (void);     /* also shows a banner for other BRKs */
void bbc_disarm_brk_ret (void);
void bbc_set_brk_debug_mode_only (void);        /* show a banner for BRKs */

/* Open or close a file with OSFIND. The mode is OSFIND's reason code (for
** example &40 to open for input, 0 to close) and the name is terminated with
** a CR, not a zero. Returns the file handle, or 0 if the file was not found.
*/
unsigned char __fastcall__ bbc_osfind (unsigned char mode, const char* name);

/* Close a file with OSFIND. Returns 0. */
int __fastcall__ bbc_close_file (unsigned char channel);

/* Character codes */
#define CH_ESC          0x1B
#define CH_CURS_UP      0x8B
#define CH_CURS_DOWN    0x8A
#define CH_CURS_LEFT    0x88
#define CH_CURS_RIGHT   0x89

#define CH_TAB          0x09   /* tabulator */
#define CH_EOL          0x0D   /* end-of-line marker */
#define CH_CLR          0x0C   /* clear screen */
#define CH_BEL          0x07   /* bell */
#define CH_DEL          0x7F   /* back space (delete char to the left) */
#define CH_RUBOUT       0x7F   /* back space (old, deprecated) */
#define CH_ENTER        0x0D    /* RETURN is 13 */

/* Function keys, as returned by cgetc(). The BBC keyboard labels them f0 to
** f9. Whether cgetc() returns these codes depends on how the function keys are
** set up (OSBYTE &E1 to &E3). Note that f8 and f9 return the same codes as
** the cursor left and right keys.
*/
#define CH_F0           0x80
#define CH_F1           0x81
#define CH_F2           0x82
#define CH_F3           0x83
#define CH_F4           0x84
#define CH_F5           0x85
#define CH_F6           0x86
#define CH_F7           0x87
#define CH_F8           0x88
#define CH_F9           0x89

/* SHIFT + f0 to f9 */
#define CH_SHIFT_F0     0x90
#define CH_SHIFT_F1     0x91
#define CH_SHIFT_F2     0x92
#define CH_SHIFT_F3     0x93
#define CH_SHIFT_F4     0x94
#define CH_SHIFT_F5     0x95
#define CH_SHIFT_F6     0x96
#define CH_SHIFT_F7     0x97
#define CH_SHIFT_F8     0x98
#define CH_SHIFT_F9     0x99

/* CTRL + f0 to f9 */
#define CH_CTRL_F0      0xA0
#define CH_CTRL_F1      0xA1
#define CH_CTRL_F2      0xA2
#define CH_CTRL_F3      0xA3
#define CH_CTRL_F4      0xA4
#define CH_CTRL_F5      0xA5
#define CH_CTRL_F6      0xA6
#define CH_CTRL_F7      0xA7
#define CH_CTRL_F8      0xA8
#define CH_CTRL_F9      0xA9

#define CH_ULCORNER     42
#define CH_URCORNER     42
#define CH_LLCORNER     42
#define CH_LRCORNER     42
#define CH_TTEE         42
#define CH_BTEE         42
#define CH_LTEE         42
#define CH_RTEE         42
#define CH_CROSS        42
#define CH_HLINE        45
#define CH_VLINE        58

/* Colour defines (logical colours 0-7, as used by conio) */
#define COLOR_BLACK         0
#define COLOR_RED           1
#define COLOR_GREEN         2
#define COLOR_YELLOW        3
#define COLOR_BLUE          4
#define COLOR_VIOLET        5
#define COLOR_CYAN          6
#define COLOR_WHITE         7

#endif
