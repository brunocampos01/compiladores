#!/usr/bin/env bash
# Compila cada parte do trabalho e compara a saída de cada teste
# (testes_e_logs/*.x) com a saída esperada (testes_e_logs/expected/*.txt).
#
# Uso:
#   ./run_tests.sh            # roda os testes
#   ./run_tests.sh --update   # regrava as saídas esperadas (revise o git diff depois!)
#
# Requisitos: java e javac no PATH. O JavaCC só é necessário para regerar o parser
# a partir do .jj (veja o README).

set -u

ROOT="$(cd "$(dirname "$0")" && pwd)"
UPDATE=0
[ "${1:-}" = "--update" ] && UPDATE=1

BUILD="$(mktemp -d)"
trap 'rm -rf "$BUILD"' EXIT

passed=0
failed=0

# run_part <pasta> <flags do compilador>
run_part() {
    local part="$1" flags="$2"
    local classes="$BUILD/$part"

    cd "$ROOT/$part" || exit 1
    mkdir -p "$classes" testes_e_logs/expected

    if ! javac -nowarn -encoding UTF-8 -d "$classes" \
            $(find parser recovery syntacticTree -name '*.java' 2>/dev/null) 2>"$BUILD/javac.log"; then
        echo "FAIL  $part: javac falhou"
        cat "$BUILD/javac.log"
        failed=$((failed + 1))
        return
    fi

    for input in testes_e_logs/*.x; do
        local name expected actual
        name="$(basename "$input" .x)"
        expected="testes_e_logs/expected/$name.txt"
        actual="$BUILD/$part-$name.txt"

        # stdout e stderr juntos; remove \r para a comparação funcionar no Windows
        java -Dfile.encoding=UTF-8 -cp "$classes" parser.langX $flags "$input" 2>&1 | tr -d '\r' > "$actual"

        if [ "$UPDATE" = 1 ]; then
            cp "$actual" "$expected"
            echo "UPDATE $part/$expected"
        elif [ ! -f "$expected" ]; then
            echo "FAIL  $part/$input: falta $expected (rode com --update)"
            failed=$((failed + 1))
        elif diff -u --strip-trailing-cr "$expected" "$actual" > "$BUILD/diff.txt"; then
            echo "ok    $part/$input"
            passed=$((passed + 1))
        else
            echo "FAIL  $part/$input"
            cat "$BUILD/diff.txt"
            failed=$((failed + 1))
        fi
    done
}

run_part trabalho_parte_01-analisador_lexico    "-short"
run_part trabalho_parte_02-analisador_sintatico ""
run_part trabalho_parte_03-arvore_sintatica     "-print_tree"

if [ "$UPDATE" = 0 ]; then
    echo
    echo "$passed passed, $failed failed"
    [ "$failed" = 0 ]
fi
