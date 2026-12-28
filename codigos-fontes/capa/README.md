# Capa e identidade visual da saga

A capa de cada volume é um SVG gerado a partir de um modelo comum, exportado em JPEG de 1600 x 2560 px (o tamanho ideal da KDP para a capa de e-book, em JPEG ou TIFF e RGB, segundo a página "What criteria does my eBook's cover image need to meet?" da KDP, lida em 16/12/2026). As decisões estão no [ADR003](../../documentacoes/registros-de-decisao-de-arquitetura/ADR003-capa-de-codigo-real.md), que substitui o ADR001 no que toca à capa, e no [ADR005](../../documentacoes/registros-de-decisao-de-arquitetura/ADR005-colecao-saga-e-volume.md), que põe a coleção no alto. O desenho é o do repositório central, comum a todos os livros.

## Pastas

- `modelo.svg` e `gerar-capa.sh`: a estrutura fixa da capa (faixa da coleção no alto, título, bloco de código, faixa da saga e autor), com marcas `@@...@@` no lugar do que muda por volume, e o script que a gera; os dois são cópias do repositório central (`modelo-da-capa.svg` e `gerar-capa.sh`), comuns a todos os livros (o `modelo.svg` do livro do .NET muda pela tarefa 343 do repositório dele); a regra 9 confere só o `gerar-capa.sh`, e a igualdade do `modelo.svg` se confere à mão
- `fontes/`: Source Serif 4 (só a capa usa), Inter e JetBrains Mono (só o bloco de código da capa e as variantes de código usam), com as licenças OFL 1.1
- `alternativas/`: as capas deste livro que foram propostas (a em uso é a `b4-trocadilho-programa-roxa`, de que o modelo hoje difere na faixa da coleção, na saga e na falta do número do volume, e a capa anterior está lá como `d-degraus-das-versoes`), cada uma com o SVG e a prévia em JPEG; veja o [README dela](alternativas/README.md)
- `volume-a-verificar/`: `dados.env` (textos e cores), `codigo.svg` (o bloco de código da capa, com os números de linha, o destaque e o `dotnet run`) e `capa.jpg` (o resultado)

## Gerar a capa

```sh
cd codigos-fontes/capa
sh gerar-capa.sh volume-a-verificar
```

O script embute as três fontes no SVG e exporta pelo Quick Look do macOS (`qlmanage` e `sips`); em outro sistema, troque essa etapa por outra ferramenta de rasterização. Para refazer a prévia de uma alternativa, `sh gerar-capa.sh alternativas/NOME`. Com um argumento só, ele é sempre o alvo e a pasta da capa é a do script; de outra pasta, `sh codigos-fontes/capa/gerar-capa.sh volume-a-verificar` vale, e com dois argumentos o primeiro é a pasta da capa.

O `gerar-capa.sh` é uma cópia igual à do repositório central, que é a fonte única (ADR013); não se edita aqui. Ele não executa o `dados.env`: lê uma linha `CHAVE="valor"` por vez, com o valor entre aspas duplas, e para na linha fora desse formato, na chave que não conhece e no valor com aspas duplas, barra invertida ou `@@`. Comentário só em linha própria, começada por `#`.

**A capa não entra no EPUB da KDP.** O `_quarto.yml` não tem `epub-cover-image`, porque a Amazon KDP não converteu o EPUB com a capa dentro no livro do .NET (decisão "Capa no EPUB" em `documentacoes/publicacao-kdp.md`). O `capa.jpg` é enviado à parte, na etapa de capa do painel da KDP. O EPUB só para leitura, com a capa dentro, sai pela linha de comando (`quarto render --to epub -M epub-cover-image:capa/volume-a-verificar/capa.jpg --output-dir _book/com-capa`, dentro de `codigos-fontes/`), com o mesmo nome do EPUB da KDP, só em `_book/com-capa/`; só o de `_book/` vai ao painel. Na CI e na release, o `capa-do-epub` do `livro.yml` e do `publicar.yml` gera o mesmo arquivo com `-com-capa` no nome, e esse nome também nunca vai ao painel.

**A capa abre o PDF.** O `include-in-header` do `pdf` no `_quarto.yml` põe o `volume-a-verificar/capa.jpg` em página inteira, antes da folha de rosto, centrado pela altura da página sobre o fundo `#1A0F3D`, que é o fundo liso da capa (as faixas laterais saem dessa cor, porque o A5 é mais largo que a capa). A faixa da coleção continua nessas laterais: o bloco desenha, atrás da capa, um retângulo `#B794F6` com a altura da faixa (190 de 2560 px). Se o caminho, o fundo, o destaque ou a altura da faixa mudar, o bloco muda junto (decisão "Capa no PDF" em `documentacoes/publicacao-kdp.md`).

**O número do volume fica fora da capa** até ser definido (tarefa #269): o `VOLUME` do `dados.env` leva só um espaço, porque o script recusa valor vazio. Depois, o número aparece à direita do nome do autor.

## Novo volume

Copie `volume-a-verificar/` para `volume-N/`, mude os textos e as cores (`FUNDO`, `TINTA`, `DESTAQUE`, `FILETE`, `REALCE`, `COMENTARIO` e `NUMERO`) em `dados.env` e escreva o programa do volume em `codigo.svg` (um fragmento SVG, só com os elementos, sem a marca `<svg>`, no sistema de coordenadas de 1600 x 2560 px e na área entre y 980 e 2230; as cores vão pelas classes `dest`, `com`, `num`, `realce`, `tr-dest` e `tr-filete` do modelo, nunca por `@@...@@`, que o fragmento não troca) e rode o script. O formato do `dados.env` está em "Gerar a capa".

O `codigo.svg` deste livro envolve tudo num `<g>` que desliga as ligaduras da JetBrains Mono (`font-variant-ligatures` e `font-feature-settings`), porque ela funde `++` num glifo só e a capa depende de ver os quatro sinais de mais.

## Paleta deste livro

| Uso | Cor |
| --- | --- |
| Fundo (`FUNDO`) | #1A0F3D |
| Texto (`TINTA`) | #F4EFFF |
| Destaque, a cor do volume (`DESTAQUE`), também o fundo da faixa da coleção | #B794F6 |
| Filetes (`FILETE`) e comentário do código (`COMENTARIO`) | #9C8FC4 |
| Números de linha (`NUMERO`) | #6F5FA3 |
| Realce da linha de código (`REALCE`, opacidade do destaque) | 0,16 |
| Roxo do miolo | #5B3BB0 |

O texto da faixa da coleção usa a cor do fundo, com contraste de 7,3 para 1. As cores são próprias de cada livro; o Daniel manteve estas em 28/12/2026 (tarefa #288).
