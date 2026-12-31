#!/bin/sh
# Cria o ZIP de entrega do TP2 e valida-o: descompacta numa pasta temporaria,
# compila do zero e corre os testes.
# Uso (na raiz do repositorio):  sh entrega.sh
cd "$(dirname "$0")" || exit 1

ZIP="TP2_2025163203_2025162839_2025163608.zip"
PDF=$(ls relatorio/*.pdf 2>/dev/null | head -n 1)

[ -n "$PDF" ] && [ -f "$PDF" ] || { echo "ERRO: falta o PDF do relatorio em relatorio/"; exit 1; }
for f in src/greenscript.l src/greenscript.y src/Makefile README.md testes/run_tests.sh; do
    [ -f "$f" ] || { echo "ERRO: falta $f"; exit 1; }
done
command -v zip >/dev/null || { echo "ERRO: instalar 'zip'"; exit 1; }

# testes antigos do TP1 (01_*.gs ...) falham com o parser do TP2
if ls testes/[0-9][0-9]_* >/dev/null 2>&1; then
    echo "AVISO: ha testes do TP1 em testes/ (nomes 01_*, 02_* ...). Apagar antes de entregar."
fi

# area de preparacao limpa (sem ficheiros gerados)
TMP=$(mktemp -d) || exit 1
trap 'rm -rf "$TMP"' EXIT
mkdir "$TMP/pkg"
mkdir "$TMP/pkg/src"
cp src/greenscript.l src/greenscript.y src/Makefile "$TMP/pkg/src/"
cp -r testes "$TMP/pkg/testes"
cp README.md "$TMP/pkg/README.md"
cp "$PDF" "$TMP/pkg/Relatorio_TP2.pdf"

rm -f "$ZIP"
(cd "$TMP/pkg" && zip -q -r "$TMP/$ZIP" .) || { echo "ERRO: zip falhou"; exit 1; }
cp "$TMP/$ZIP" "$ZIP"
echo "Criado: $ZIP"

# validacao: descompactar, compilar do zero, correr testes
mkdir "$TMP/check"
unzip -q "$ZIP" -d "$TMP/check" || exit 1
echo "--- compilar do zero"
(cd "$TMP/check/src" && make 2>&1) || { echo "ERRO: nao compilou"; exit 1; }
(cd "$TMP/check/src" && bison -Wall -Werror=conflicts-sr -Werror=conflicts-rr -o "$TMP/g.tab.c" greenscript.y) \
    || { echo "ERRO: a gramatica tem conflitos"; exit 1; }
echo "--- testes"
sh "$TMP/check/testes/run_tests.sh" | tail -n 1
sh "$TMP/check/testes/run_tests.sh" >/dev/null || { echo "ERRO: ha testes a falhar"; exit 1; }
echo "OK: $ZIP pronto para submeter no InforEstudantes"
