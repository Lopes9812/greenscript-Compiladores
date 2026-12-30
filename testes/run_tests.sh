#!/bin/sh

export LC_ALL=C

cd "$(dirname "$0")" || exit 1

(cd ../src && make) || {
    echo "Erro ao compilar"
    exit 1
}

ok=0
falhou=0

saida=$(mktemp) || exit 1
trap 'rm -f "$saida"' EXIT

for f in *.gs; do

    esperado="${f%.gs}.esp"

    if [ ! -f "$esperado" ]; then
        echo "FALHA $f: ficheiro .esp em falta"
        falhou=$((falhou+1))
        continue
    fi

    case "$(tail -n 1 "$esperado")" in
        "Análise concluída: ficheiro lexical e sintaticamente válido")
            codigo_esperado=0
            ;;
        "Ficheiro inválido")
            codigo_esperado=1
            ;;
        *)
            echo "FALHA $f: resultado esperado malformado"
            falhou=$((falhou+1))
            continue
            ;;
    esac

    ../src/greenscript "$f" > "$saida" 2>&1
    codigo_obtido=$?

    if diff -q "$saida" "$esperado" >/dev/null &&
       [ "$codigo_obtido" -eq "$codigo_esperado" ]; then

        echo "OK    $f"
        ok=$((ok+1))

    else

        echo "FALHA $f"
        diff -u "$esperado" "$saida"
        echo "Código esperado: $codigo_esperado"
        echo "Código obtido: $codigo_obtido"

        falhou=$((falhou+1))
    fi

done

echo "----------------------------------------"
echo "Total: $((ok+falhou))"
echo "Passaram: $ok"
echo "Falharam: $falhou"

[ "$falhou" -eq 0 ]