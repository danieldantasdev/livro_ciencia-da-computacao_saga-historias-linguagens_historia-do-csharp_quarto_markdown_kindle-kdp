# Capa e identidade visual da saga

A capa de cada volume é um SVG gerado a partir de um modelo comum, exportado em JPEG de 1600 x 2560 px (o tamanho ideal da KDP para a capa de e-book, em JPEG ou TIFF e RGB, segundo a página "What criteria does my eBook's cover image need to meet?" da KDP, lida em 16/12/2026); a contracapa digital sai com 1920 x 2560 px, na proporção da tela do Kindle E-reader. O desenho é o do repositório central, comum a todos os livros das sagas, e a decisão está no [ADR006](../../documentacoes/registros-de-decisao-de-arquitetura/ADR006-capa-com-selo-e-desenho.md).

## Pastas

- `modelo.svg`, `modelo-da-contracapa.svg`, `modelo-da-capa-aberta.svg` e `gerar-capa.sh`: a estrutura fixa da capa digital, da contracapa e da capa do livro impresso, com marcas `@@...@@` no lugar do que muda por volume, e o script que gera as peças. São cópias do repositório central (o `modelo.svg` é o `modelo-da-capa.svg` de lá); a regra 9 confere só o `gerar-capa.sh`, e a igualdade dos modelos se confere à mão
- `fontes/`: Source Serif 4, que a capa usa, e Inter e JetBrains Mono, que só as capas alternativas (e, no caso da Inter, as figuras) usam, com as licenças OFL 1.1
- `alternativas/`: as capas deste livro que foram propostas antes do desenho atual, cada uma com o SVG e a prévia em JPEG; veja o [README dela](alternativas/README.md)
- `volume-94/`: `dados.env` (textos, tamanhos de letra e cor), `desenho.svg` (o desenho da capa, só os elementos, numa área de 1000 x 800), `capa.jpg` e `contracapa.jpg` (a capa e a contracapa digitais) e as peças do livro impresso: `impressa-aberta.pdf` (a que vai à KDP), `impressa-aberta-linhas.jpg` (só para conferir, com as dobras e o corte), `impressa-frente.jpg`, `impressa-lombada.jpg` e `impressa-contracapa.jpg`

## Gerar a capa

```sh
cd codigos-fontes/capa
sh gerar-capa.sh volume-94
```

O script embute as fontes e o desenho no SVG e exporta pelo Quick Look do macOS (`qlmanage` e `sips`); em outro sistema, troque essa etapa por outra ferramenta de rasterização. Sem o `desenho.svg`, a capa não é gerada. As cinco peças do livro impresso só saem com o número de páginas no `PAGINAS` do `dados.env`; com um espaço, o script avisa e gera só a capa e a contracapa digitais. O valor é o do miolo: as páginas do PDF menos a capa e a contracapa (454 menos 2, em 30/12/2026). Mudou o número de páginas, a lombada muda de largura: trocar o `PAGINAS` e gerar de novo. Para refazer a prévia de uma alternativa, `sh gerar-capa.sh alternativas/NOME`. Com um argumento só, ele é sempre o alvo e a pasta da capa é a do script; de outra pasta, `sh codigos-fontes/capa/gerar-capa.sh volume-94` vale, e com dois argumentos o primeiro é a pasta da capa.

O `gerar-capa.sh` não se edita aqui: a fonte única é o repositório central (ADR013 dele). Ele não executa o `dados.env`: lê uma linha `CHAVE="valor"` por vez, com o valor entre aspas duplas, e para na linha fora desse formato, na chave que não conhece e no valor com aspas duplas, barra invertida ou `@@`. Comentário só em linha própria, começada por `#`. A linha de texto que sobra leva um espaço (`" "`), como a segunda do subtítulo (`APOIO_2`).

## O desenho

O desenho é um dó sustenido na clave de sol. Três cuidados ao mexer nele: a nota e o sustenido ficam no terceiro espaço da pauta (no primeiro, seria fá sustenido, isto é, F#); a haste desce pela esquerda da nota, como manda a escrita musical acima da linha do meio; e só entram as três cores da regra do repositório central. O traço, as cores, os tamanhos de letra e as conferências estão na seção "Capa" de `documentacoes/livros/README.md` de lá. O Daniel aprova a capa inteira, também em miniatura, antes de ela valer.

## Onde a capa entra

**A capa não entra no EPUB da KDP.** O `_quarto.yml` não tem `epub-cover-image`, porque a Amazon KDP não converteu o EPUB com a capa dentro no livro do .NET (decisão "Capa no EPUB" em `documentacoes/publicacao-kdp.md`). O `capa.jpg` é enviado à parte, na etapa de capa do painel da KDP. O EPUB só para leitura, com a capa dentro, sai pela linha de comando (`quarto render --to epub -M epub-cover-image:capa/volume-94/capa.jpg --output-dir _book/com-capa`, dentro de `codigos-fontes/`), com o mesmo nome do EPUB da KDP, só em `_book/com-capa/`; só o de `_book/` vai ao painel. Na CI e na release, o `capa-do-epub` do `livro.yml` e do `publicar.yml` gera o mesmo arquivo com `-com-capa` no nome, e esse nome também nunca vai ao painel.

**A capa abre o PDF.** O `include-in-header` do `pdf` no `_quarto.yml` põe o `volume-94/capa.jpg` em página inteira, antes da folha de rosto, centrado pela altura da página sobre o fundo `#43256B`, a cor da coleção (as faixas laterais saem dessa cor, porque o A5 é mais largo que a capa). Se o caminho ou a cor mudar, o bloco muda junto (decisão "Capa no PDF" em `documentacoes/publicacao-kdp.md`).

**A contracapa fecha o PDF e o EPUB,** inclusive o da KDP. No PDF, quem a põe é o mesmo bloco do `_quarto.yml`; no EPUB, o `templates/ajustar-epub.sh`, pela chave `contracapa` do `_quarto.yml`.

**O número do volume** (94, o `VOLUME` do `dados.env`) aparece no selo. O Daniel o fixou em 28/12/2026 (ADR005).

## Cores

| Uso | Cor |
| --- | --- |
| Fundo da capa (`FUNDO`), a cor da coleção "O sistema e as linguagens" | #43256b |
| Textos e parte principal do desenho | #f1e3bd |
| Parte secundária do desenho (a pauta) | #cdb37c |
| Roxo do miolo | #5B3BB0 |
