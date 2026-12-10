%option noyywrap yylineno nounput noinput nodefault
%x COMENTARIO

%{
#include <stdio.h>
#include "greenscript.tab.h"

int erro_lexico = 0;
int fim_ficheiro = 0;

static int erro(void);
%}

ID_ESTUFA       EST-[A-Z]{2}[0-9]{2}
CAND_ESTUFA     EST-[A-Za-z0-9_]*
INTEIRO         (0|[1-9][0-9]*)
CANDIDATO       [A-Za-z0-9_]+

CONT            [\x80-\xBF]
UTF8_2          [\xC2-\xDF]{CONT}
UTF8_3          (\xE0[\xA0-\xBF]|[\xE1-\xEC\xEE-\xEF]{CONT}|\xED[\x80-\x9F]){CONT}
UTF8_4          (\xF0[\x90-\xBF]|[\xF1-\xF3]{CONT}|\xF4[\x80-\x8F]){CONT}{2}
UTF8            ({UTF8_2}|{UTF8_3}|{UTF8_4})

%%

    /* O # inicia um comentário mesmo sem espaço após o token anterior. */
[ \t\r\n]+             { }
"#"                    BEGIN(COMENTARIO);
<COMENTARIO>[^\r\n]+   { }
<COMENTARIO>[\r\n]     BEGIN(INITIAL);

    /* Palavras reservadas */
"PROGRAMA"        return PROGRAMA;
"LIGAR"           return LIGAR;
"DESLIGAR"        return DESLIGAR;
"ABRIR"           return ABRIR;
"FECHAR"          return FECHAR;
"AQUECER"         return AQUECER;
"PARAR"           return PARAR;
"REGAR"           return REGAR;
"ESPERAR"         return ESPERAR;
"SE"              return SE;
"SENAO"           return SENAO;
"HUMIDADE"        return HUMIDADE;
"REPETIR"         return REPETIR;

    /* Identificadores e inteiros */
{ID_ESTUFA}       return ID_ESTUFA;
{INTEIRO}         return INTEIRO;

    /* Operadores relacionais */
"<="              return MENOR_IGUAL;
">="              return MAIOR_IGUAL;
"=="              return IGUAL;
"!="              return DIFERENTE;
"<"               return MENOR;
">"               return MAIOR;

    /* Operadores aritméticos */
"+"               return MAIS;
"-"               return MENOS;
"*"               return VEZES;

    /* Delimitadores */
"("               return ABRE_PAR;
")"               return FECHA_PAR;
"{"               return ABRE_CHAVETA;
"}"               return FECHA_CHAVETA;
","               return VIRGULA;
";"               return PONTO_VIRG;

    /* Em caso de empate, as regras válidas anteriores têm prioridade. */
{CAND_ESTUFA}     |
{CANDIDATO}       |
{UTF8}            |
.                 return erro();

    /* O ficheiro também pode terminar dentro de um comentário. */
<INITIAL,COMENTARIO><<EOF>> {
    BEGIN(INITIAL);
    fim_ficheiro = 1;
    return 0;
}

%%

static int erro(void)
{
    printf("Erro lexical na linha %d: '%s'\n", yylineno, yytext);
    erro_lexico = 1;
    return 0;
}
