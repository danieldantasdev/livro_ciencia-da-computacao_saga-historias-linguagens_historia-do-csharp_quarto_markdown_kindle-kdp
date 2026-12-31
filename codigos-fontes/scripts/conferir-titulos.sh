#!/bin/sh
# Acusa o título terminado em "#" colado numa palavra, como "O que é o C#": o Pandoc lê o "#" como o fecho
# do título e o descarta, e o livro sai com "O que é o C". A forma certa é "C\#".
# Uso: conferir-titulos.sh [pasta]
# Sem a pasta, lê os capítulos, os apêndices e os .qmd de codigos-fontes/.
# Vê o título com "#" no começo da linha, inclusive dentro de citação (>) ou de item de lista, com ou sem
# atributos ({#sec-x}); fica de fora o bloco de código e o fecho separado por espaço ("## Título ##").
# Não vê o título em as listas marcadas com "(1)", "(a)", "ii." ou "#." e a definição (":   ## ...").
# Não lê os nomes das partes no _quarto.yml nem o título sublinhado (que não perde o "#"), e acusa sem
# necessidade a linha com essa forma em comentário HTML ou no cabeçalho YAML.

if [ -n "$1" ]; then
  set -- "$1"/*.qmd
else
  [ -d codigos-fontes/capitulos ] && [ -d codigos-fontes/apendices ] || { echo "capítulos ou apêndices não encontrados em codigos-fontes/" >&2; exit 2; }
  set -- codigos-fontes/capitulos/*.qmd codigos-fontes/apendices/*.qmd codigos-fontes/*.qmd
fi

status=0
lidos=0
for arquivo in "$@"; do
  [ -f "$arquivo" ] || continue
  lidos=$((lidos + 1))
  achados=$(LC_ALL=C awk -v nome="$(basename "$arquivo")" '
    match($0, /^[ \t]*(```+|~~~+)/) {
      cerca = substr($0, RSTART, RLENGTH); sub(/^[ \t]*/, "", cerca)
      # três crases seguidas de outra crase na mesma linha são código em linha, e não abertura de bloco
      if (aberta == "") { if (cerca ~ /^~/ || index(substr($0, RSTART + RLENGTH), "`") == 0) aberta = cerca }
      else if (index(cerca, aberta) == 1) aberta = ""
    }
    aberta != "" { next }
    /^(>[ \t]*|([-*+]|([0-9]+|[A-Za-z])[.)])[ \t]+)*#+[ \t]/ {
      titulo = $0
      sub(/[ \t\r]+$/, "", titulo)
      sub(/[ \t]*\{[^}]*\}$/, "", titulo)
      if (titulo ~ /[^ \t#\\]#+$/) print nome ":" FNR ": o \"#\" do fim do título se perde; escreva \\#: " $0
    }
  ' "$arquivo")
  if [ -n "$achados" ]; then
    printf '%s\n' "$achados"
    status=1
  fi
done
[ "$lidos" -gt 0 ] || { echo "nenhum .qmd encontrado" >&2; exit 2; }
exit $status
