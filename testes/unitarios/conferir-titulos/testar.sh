#!/bin/sh
# Teste do codigos-fontes/scripts/conferir-titulos.sh.
# Uso: sh testes/unitarios/conferir-titulos/testar.sh
raiz=$(cd "$(dirname "$0")/../../.." && pwd) || exit 1
script=$raiz/codigos-fontes/scripts/conferir-titulos.sh
tmp=$(mktemp -d) || exit 1
trap 'rm -rf "$tmp"' EXIT
falhas=0

# caso nome status-esperado texto
caso() {
  rm -f "$tmp"/*.qmd
  printf '%b' "$3" >"$tmp/a.qmd"
  sh "$script" "$tmp" >"$tmp/saida" 2>&1
  obtido=$?
  [ "$obtido" = "$2" ] || { echo "FALHOU $1: status $obtido, esperado $2"; cat "$tmp/saida"; falhas=1; }
}

caso "título terminado em C#" 1 '## O que é o C#\n'
caso "com atributos" 1 '## O C# {#sec-a}\n'
caso "com espaço no fim" 1 '## O C#  \n'
caso "com fim de linha do Windows" 1 '## O C#\r\n'
caso "em citação" 1 '> ## O C#\n'
caso "em item de lista" 1 '- ## O C#\n'
caso "em item numerado" 1 '1. ## O C#\n'
caso "em item com asterisco" 1 '* ## O C#\n'
caso "em item com mais" 1 '+ ## O C#\n'
caso "em item numerado com parêntese" 1 '1) ## O C#\n'
caso "em item com letra" 1 'a. ## O C#\n'
caso "depois de código em linha de três crases" 1 '``` a ``` texto\n\n## O C#\n'
caso "bloco de til com crase na abertura" 0 '~~~ `x`\n## O C#\n~~~\n'
caso "em item com maiúscula" 1 'A.  ## O C#\n'
caso "em item de dois algarismos" 1 '10. ## O C#\n'
caso "em lista dentro de citação" 1 '> - ## O C#\n'
caso "em citação sem espaço" 1 '>## O C#\n'
caso "hífen colado não é item de lista" 0 '-## O C#\n'
caso "dois sustenidos colados" 1 '## O C##\n'
caso "depois de um bloco de código" 1 '```sh\nls\n```\n## O C#\n'
caso "depois de um bloco de til" 1 '~~~\nls\n~~~\n## O C#\n'
caso "sustenido com barra" 0 '## O C\\#\n'
caso "sustenido no meio" 0 '## C# e o resto\n'
caso "fecho separado por espaço" 0 '## Título ##\n'
caso "prosa terminada em C#" 0 'Uma frase sobre o C#\n'
caso "sem espaço depois do # não é título" 0 '#C#\n'
caso "dentro de bloco de código" 0 '```sh\n# compila o C#\n```\n'
caso "cerca menor dentro da maior" 0 '````md\n```\n## O C#\n````\n'

caso "depois de um bloco recuado" 1 '  ```sh\nls\n  ```\n## O C#\n'

caso "título em bloco recuado" 0 '  ```md\n## O C#\n  ```\n'
caso "título em bloco de til" 0 '~~~md\n## O C#\n~~~\n'
caso "cerca fechada com outro recuo" 1 '  ```sh\nls\n```\n## O C#\n'

# Raiz do livro: sem argumento, lê também os .qmd de codigos-fontes/ e exige as duas pastas.
mkdir -p "$tmp/livro/codigos-fontes"
printf 'texto\n' >"$tmp/livro/codigos-fontes/index.qmd"
(cd "$tmp/livro" && sh "$script" >/dev/null 2>&1)
[ $? = 2 ] || { echo "FALHOU raiz sem capítulos nem apêndices: esperado status 2"; falhas=1; }
mkdir -p "$tmp/livro/codigos-fontes/capitulos" "$tmp/livro/codigos-fontes/apendices"
printf '## O C#\n' >"$tmp/livro/codigos-fontes/index.qmd"
(cd "$tmp/livro" && sh "$script" >/dev/null 2>&1)
[ $? = 1 ] || { echo "FALHOU título num .qmd de codigos-fontes/: esperado status 1"; falhas=1; }

# O achado traz o nome do arquivo e a linha.
rm -f "$tmp"/*.qmd
printf 'texto\n## O C#\n' >"$tmp/a.qmd"
sh "$script" "$tmp" 2>&1 | grep -q '^a\.qmd:2: ' || { echo "FALHOU mensagem sem arquivo e linha"; falhas=1; }

# Sem argumento, lê os capítulos e os apêndices, e exige cada uma das pastas.
for pasta in capitulos apendices; do
  rm -rf "$tmp/livro"
  mkdir -p "$tmp/livro/codigos-fontes/capitulos" "$tmp/livro/codigos-fontes/apendices"
  printf '## O C#\n' >"$tmp/livro/codigos-fontes/$pasta/a.qmd"
  (cd "$tmp/livro" && sh "$script" >/dev/null 2>&1)
  [ $? = 1 ] || { echo "FALHOU título em $pasta/: esperado status 1"; falhas=1; }
  rm -rf "$tmp/livro/codigos-fontes/$pasta"
  printf 'texto\n' >"$tmp/livro/codigos-fontes/index.qmd"
  (cd "$tmp/livro" && sh "$script" >/dev/null 2>&1)
  [ $? = 2 ] || { echo "FALHOU raiz sem $pasta/: esperado status 2"; falhas=1; }
done

# Entrada vazia: pasta sem .qmd e raiz sem as pastas do livro.
sh "$script" "$tmp/nao-existe" >/dev/null 2>&1
[ $? = 2 ] || { echo "FALHOU pasta sem .qmd: esperado status 2"; falhas=1; }
(cd "$tmp" && sh "$script" >/dev/null 2>&1)
[ $? = 2 ] || { echo "FALHOU sem as pastas do livro: esperado status 2"; falhas=1; }
(cd "$raiz" && sh "$script" >"$tmp/saida" 2>&1) || { echo "FALHOU o livro tem título que perde o #"; cat "$tmp/saida"; falhas=1; }

[ $falhas = 0 ] && echo "conferir-titulos: ok"
exit $falhas
