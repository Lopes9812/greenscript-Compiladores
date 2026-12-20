%{
#include <stdio.h>
#include <stdlib.h>

int yylex(void);
void yyerror(const char *message);

extern FILE *yyin;
extern char *yytext;
extern int yylineno;
extern int erro_lexico;
extern int fim_ficheiro;
%}

%token PROGRAMA ID_ESTUFA INTEIRO
%token LIGAR DESLIGAR ABRIR FECHAR PARAR AQUECER REGAR ESPERAR
%token REPETIR SE SENAO HUMIDADE
%token MENOR "<" MENOR_IGUAL "<=" MAIOR ">" MAIOR_IGUAL ">=" IGUAL "==" DIFERENTE "!="
%token MAIS "+" MENOS "-" VEZES "*"
%token ABRE_PAR "(" FECHA_PAR ")" ABRE_CHAVETA "{" FECHA_CHAVETA "}"
%token VIRGULA "," PONTO_VIRG ";"

%define parse.error detailed
%define parse.lac full
%start file

%%

file
    : program
    | file program
    ;

program
    : PROGRAMA ID_ESTUFA block
    ;

block
    : "{" instructions "}"
    ;

instructions
    : instruction
    | instructions instruction
    ;

instruction
    : command ";"
    | REPETIR "(" expression ")" block
    | SE "(" condition ")" block optional_else
    ;

command
    : no_arg_command "(" ")"
    | one_expr_command "(" expression ")"
    | LIGAR "(" ID_ESTUFA ")"
    | REGAR "(" expression "," expression ")"
    ;

no_arg_command
    : DESLIGAR
    | ABRIR
    | FECHAR
    | PARAR
    ;

one_expr_command
    : AQUECER
    | ESPERAR
    ;

optional_else
    : %empty
    | SENAO block
    ;

condition
    : HUMIDADE "(" INTEIRO ")" relational_operator expression
    ;

relational_operator
    : "<"
    | "<="
    | ">"
    | ">="
    | "=="
    | "!="
    ;

expression
    : term
    | expression "+" term
    | expression "-" term
    ;

term
    : factor
    | term "*" factor
    ;

factor
    : INTEIRO
    | "(" expression ")"
    ;

%%

void yyerror(const char *msg)
{
    if (erro_lexico)
        return;

    if (yychar == YYEOF)
        printf("Erro na linha %d: fim inesperado do ficheiro. %s\n",
               yylineno, msg);
    else
        printf("Erro na linha %d: '%s'. %s\n",
               yylineno, yytext, msg);
}

int main(int argc, char *argv[])
{
    int result;

    if (argc != 2) {
        fprintf(stderr, "Uso: %s <ficheiro.gs>\n", argv[0]);
        return 1;
    }

    yyin = fopen(argv[1], "r");
    if (yyin == NULL) {
        perror(argv[1]);
        return 1;
    }

    result = yyparse();
    fclose(yyin);

    if (result == 0 && !erro_lexico && fim_ficheiro) {
        puts("Análise concluída: ficheiro lexical e sintaticamente válido");
        return 0;
    }

    puts("Ficheiro inválido");
    return 1;
}
