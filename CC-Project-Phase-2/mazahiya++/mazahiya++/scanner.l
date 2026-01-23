%{
#include "parser.tab.h"
#include <stdio.h>
#include <stdlib.h>

int line_no = 1;
%}

DIGIT   [0-9]
LETTER  [a-zA-Z_]
ID      {LETTER}({LETTER}|{DIGIT})*
NUMBER  {DIGIT}+
STRING  \"([^\\\"]|\\.)*\"

%%
shuruat     { return SHURUAT; }
agar        { return AGAR; }
warna       { return WARNA; }
jabtak      { return JABTAK; }
likhdo      { return LIKHDO; }
adad        { return ADAD; }
banao       { return BANAO; }
barabar    { return BARABAR; }

"+"         { return PLUS; }

";"         { return ';'; }
"{"         { return '{'; }
"}"         { return '}'; }
"("         { return '('; }
")"         { return ')'; }

{NUMBER}    { yylval = atoi(yytext); return NUMBER; }
{ID}        { return ID; }
{STRING}    { return STRING; }

\n          { line_no++; }
[ \t\r]+    { }

. {
    printf("Lexical Error at line %d: Invalid token '%s'\n", line_no, yytext);
}
%%
int yywrap() { return 1; }
