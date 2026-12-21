/*
** Mark Fisher, 2026
**
** void __fastcall__ cpeeks (char* s, unsigned int length);
**
** Read length characters from the screen, starting at the cursor position and
** continuing on the following lines. The string is terminated with a zero.
** The cursor position is not changed.
*/

#include <conio.h>

void __fastcall__ cpeeks (char* s, unsigned int length)
{
    unsigned char xsize, ysize;
    unsigned char x, y;
    unsigned char startx, starty;

    screensize (&xsize, &ysize);
    startx = x = wherex ();
    starty = y = wherey ();

    while (length != 0 && y < ysize) {
        gotoxy (x, y);
        *s++ = cpeekc ();
        --length;
        if (++x >= xsize) {
            x = 0;
            ++y;
        }
    }
    *s = '\0';

    gotoxy (startx, starty);
}
