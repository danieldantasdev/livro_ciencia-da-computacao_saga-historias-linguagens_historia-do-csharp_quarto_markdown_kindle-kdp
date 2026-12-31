# ADR006: capa com selo e desenho

- **Situação:** Aceito
- **Data:** 2026-12-30
- **Tarefa:** #293

## Contexto

O Daniel escolheu em 30/12/2026 um desenho único para a capa de todos os volumes das sagas ([tarefa 431 do repositório central](https://github.com/danieldantasdev/claude-code-vertical_marketplace-skills-agents-hooks_personal-toolkit_github-actions_posix-sh-2024/issues/431)) e decidiu que este livro e o do .NET também passam para ele. A capa daqui seguia o [ADR003](ADR003-capa-de-codigo-real.md), com um programa em C# no meio, e o [ADR005](ADR005-colecao-saga-e-volume.md), com a coleção numa faixa colorida. O livro ainda é rascunho na KDP, e por isso a troca não mexe em capa publicada.

## Opções consideradas

1. **Manter a capa de código real:** guarda o trocadilho entre `C`, `C++` e `C++++`, mas este livro ficaria diferente dos outros da coleção.
2. **Pôr no meio uma imagem gerada por IA:** foi a primeira versão do desenho comum. A imagem variava de um livro para outro, e o repositório central tirou essa opção na v2.46.0.
3. **Fazer um desenho em SVG, com selo e contracapa:** todos os livros ganham o mesmo traço, o desenho se corrige no próprio repositório, e a cor do fundo diz a coleção.

## Decisão

A capa segue o desenho do repositório central: fundo na cor da coleção 4 (`#43256b`), título grande, desenho no centro, selo com "VOL. 94", a coleção no alto e a saga e o autor embaixo.

O desenho é um dó sustenido na clave de sol, alusão ao nome da linguagem, que em inglês se lê como o da nota. A nota fica no terceiro espaço da pauta: no primeiro, seria fá sustenido, que daria F#, outra linguagem.

A contracapa fecha o PDF e o EPUB. Ela só afirma o que está no livro, e por isso não fala da origem musical do nome, que nenhum capítulo conta.

## Consequências

- Substitui o ADR003 e, no ADR005, só o que toca ao desenho e às cores da capa.
- O que o ADR003 trazia do [ADR001](ADR001-identidade-visual-da-saga.md) continua valendo: JPEG de 1600 x 2560 px, nenhum logotipo do C# nem da Microsoft, o roxo `#5B3BB0` no miolo e as fontes no repositório com a licença.
- O volume ganha as peças do livro impresso, que o ADR001 deixava para depois; a largura da lombada depende do número de páginas (`PAGINAS`), e elas se geram de novo quando ele muda.
- O `codigo.svg` do volume sai do repositório; o programa continua nas capas alternativas (`b4-trocadilho-programa-roxa`).
- No PDF, as sobras dos lados da capa saem na cor da coleção, e o retângulo que prolongava a faixa deixa de existir.
- A conversão da KDP com a contracapa dentro do EPUB ainda não foi vista, e se confere antes do envio.
- O `capa.jpg` precisa ser enviado de novo ao painel da KDP antes da publicação (tarefa #69).
- Porta sem volta: depois da publicação, trocar a capa pede o envio de um arquivo novo à KDP.
