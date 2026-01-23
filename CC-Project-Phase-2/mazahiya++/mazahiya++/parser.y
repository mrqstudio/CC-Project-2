%{
#include <stdio.h>
#include <stdlib.h>

void yyerror(const char *s);
int yylex();
extern int line_no;
%}

%token SHURUAT AGAR WARNA JABTAK LIKHDO ADAD BANAO BARABAR
%token ID NUMBER STRING
%token PLUS

%%
program
    : SHURUAT '(' ')' block
      { printf("Syntax analysis successful\n"); 
      	
      }
    ;

block
    : '{' stmt_list '}'
    ;

stmt_list
    : stmt stmt_list
    | /* empty */
    ;

stmt
    : decl
    | assign
    | condition
    | loop
    | output
    ;

decl
    : ADAD ID ';'
    | ADAD ID BANAO expression ';'
    ;

assign
    : ID BANAO expression ';'
    ;

condition
    : AGAR '(' compare ')' block
    | AGAR '(' compare ')' block WARNA block
    ;

loop
    : JABTAK '(' compare ')' block
    ;

output
    : LIKHDO STRING ';'
    | LIKHDO expression ';'
    ;

compare
    : expression BARABAR expression
    ;

/* ===== Fixed Expression (No Left Recursion) ===== */

expression
    : term expression_tail
    ;

expression_tail
    : PLUS term expression_tail
    | /* empty */
    ;

term
    : ID
    | NUMBER
    ;
%%
void yyerror(const char *s)
{
    printf("Syntax Error at line %d: %s\n", line_no, s);
}
int main()
{
    yyparse();
    return 0;
}

