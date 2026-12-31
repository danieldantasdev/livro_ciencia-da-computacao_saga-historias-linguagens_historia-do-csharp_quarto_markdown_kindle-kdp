# ADR005: coleção, saga e volume

- **Situação:** Aceito
- **Data:** 2026-12-27
- **Tarefa:** #278

> Alterado pelo [ADR006](ADR006-capa-com-selo-e-desenho.md): a capa muda de desenho, sem a faixa colorida e sem as cores do ADR003, e o número do volume vai para o selo. A coleção, a saga e o número do volume continuam nela.

## Contexto

O repositório central passou a organizar os livros em coleção › saga › volume, na lista de `documentacoes/livros/`. O ADR004 descreve a organização anterior, de três sagas em Ciência da Computação, e põe o livro do .NET na saga Histórias das Plataformas e Frameworks.

## Opções consideradas

1. **Manter o ADR004:** nada muda aqui, mas os documentos passam a divergir da lista do repositório central e do nome do repositório do livro do .NET.
2. **Seguir a lista do repositório central:** os dois livros ganham a coleção, e o do .NET muda de saga.

## Decisão

Os livros seguem a organização coleção › saga › volume. Os dois livros ficam na coleção 4, "O sistema e as linguagens":

| Saga | Nome | Livro |
| --- | --- | --- |
| 21 | Histórias das Linguagens de Programação | o do C#, este |
| 23 | Histórias dos Ambientes de Execução | o do .NET |

O livro do C# é o volume 94 da saga dele, e o do .NET, o volume 28 da saga dele. O Daniel fixou os dois números em 28/12/2026 (tarefa #269): não mudam mais, mesmo que a lista do repositório central mude. O número aparece no texto, na capa ("VOL. 94") e na ficha da KDP.

A capa segue o desenho do repositório central, comum a todos os volumes: a coleção numa faixa colorida no alto, o título, a arte do livro, a saga e o autor. O Daniel escolheu em 28/12/2026 manter as cores do ADR003, índigo e lilás, entre três combinações (as outras eram verde e dourado). A arte continua a do ADR003 (tarefa #288).

## Consequências

- O `CLAUDE.md`, o `README.md` e a descrição do repositório trazem a coleção.
- A coleção entra no miolo pela página da coleção (tarefa #289) e na capa pela faixa do alto (tarefa #288), como definiu a [tarefa 336 do repositório central](https://github.com/danieldantasdev/claude-code-vertical_marketplace-skills-agents-hooks_personal-toolkit_github-actions_posix-sh-2024/issues/336). Na KDP, a série continua sendo a saga.
- O `modelo.svg` passa a ser cópia do `modelo-da-capa.svg` do repositório central, e a linha "Ciência da Computação" sai da capa.
- O repositório do livro do .NET mudou de nome, e os links daqui para ele foram trocados; o nome deste repositório não muda.
- Continuam valendo as consequências do ADR004 sobre a pasta da capa e o lugar do número do volume, na linha do autor, o ADR001, o ADR002 e a hierarquia que começa em Ciência da Computação (sem "Biblioteca de Computação").
- A pasta da capa passa a `capa/volume-94/`.
- Porta sem volta: depois da publicação (tarefa #69), mudar o número pede capa e arquivo novos na KDP.
