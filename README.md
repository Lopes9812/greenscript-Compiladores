# GreenScript — Analisador lexical e sintático (TP2)

O analisador lexical está em `src/greenscript.l` e é gerado pelo
FLEX. O analisador sintático está em `src/greenscript.y` e é
gerado pelo BISON.

## Regras principais

- Um identificador de estufa válido tem a forma `EST-AA01`.
- Um candidato iniciado por `EST-` é lido por inteiro.
  Se não tiver o formato válido, gera um único erro lexical.
- Os restantes candidatos são formados por letras, algarismos
  e underscore.
- O hífen é o operador `MENOS`; `10-2` corresponde a três tokens.
- Os operadores `+` e `*` correspondem a `MAIS` e `VEZES`.
- Os comentários iniciados por `#` são ignorados até ao fim
  da linha ou do ficheiro.
- Um carácter UTF-8 válido fora da linguagem conta como
  um único erro lexical.
- Um ficheiro deve conter um ou mais programas.
- Todos os blocos devem conter pelo menos uma instrução.
- Os comandos simples terminam com ponto e vírgula.
- A multiplicação tem precedência sobre a adição e a subtração.
- Os operadores com a mesma precedência associam à esquerda.
- Cada `SE` admite, no máximo, um bloco `SENAO`.
- Não são executadas instruções nem avaliadas expressões.

## Ferramentas utilizadas

- FLEX — geração do analisador lexical.
- BISON — geração do analisador sintático.
- GCC — compilação (comando `gcc` do Makefile).
- Make — automatização da compilação.
- Shell — execução automática dos testes.

A compilação foi verificada com BISON 3.8.2.

## Compilar e executar

A partir da pasta principal do projeto:

```sh
cd src
make
./greenscript ../testes/01_programa_minimo.gs
```

O nome do ficheiro é passado ao programa na linha de comandos.
Em `main(int argc, char *argv[])`, `argc` conta os argumentos
e `argv[1]` contém o caminho do ficheiro. A verificação
`argc != 2` confirma que foi indicado exatamente um argumento.

Para eliminar os ficheiros gerados durante a compilação:

```sh
make clean
```

## Integração com o BISON

O FLEX devolve diretamente os tokens ao analisador sintático
através da função `yylex()`. A função `yyparse()` verifica
se a sequência de tokens respeita a gramática.

O primeiro erro lexical define `erro_lexico` e termina a
leitura. A função `yyerror()` consulta essa variável para
não duplicar a mensagem de erro.

A variável `fim_ficheiro` permite confirmar que toda a
entrada foi analisada.

Um ficheiro só é considerado válido se `yyparse()` devolver
0, não tiver ocorrido nenhum erro lexical e tiver sido
atingido o fim do ficheiro.

O programa devolve 0 quando o ficheiro é válido e 1
quando é rejeitado.

## Testes

A partir da pasta principal do projeto:

```sh
sh testes/run_tests.sh
```

O script compila o projeto e compara a saída e o código
de saída de cada teste com o resultado esperado.

O conjunto de testes é constituído por:

- 6 programas válidos.
- 6 ficheiros com erros lexicais.
- 8 ficheiros com erros sintáticos.

Resultados obtidos: 20/20 testes aprovados.

## Estrutura

```
src/greenscript.l   analisador lexical (FLEX)
src/greenscript.y   analisador sintático (BISON)
src/Makefile        compilação e integração
testes/             ficheiros de entrada e resultados esperados
testes/run_tests.sh execução automática dos testes
```