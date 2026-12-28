# ADR005: coleção, saga e volume

- **Situação:** Aceito
- **Data:** 2026-12-27
- **Tarefa:** #278

## Contexto

O repositório central passou a organizar os livros em coleção › saga › volume, na lista de `documentacoes/livros/`. O ADR004 descreve a organização anterior, de três sagas em Ciência da Computação, e põe o livro do .NET na saga Histórias das Plataformas e Frameworks.

## Opções consideradas

1. **Manter o ADR004:** nada muda aqui, mas os documentos passam a divergir da lista do repositório central e do livro do .NET.
2. **Seguir a lista do repositório central:** os dois livros ganham a coleção, e o do .NET muda de saga.

## Decisão

Os livros seguem a organização coleção › saga › volume. Os dois livros ficam na coleção 4, "O sistema e as linguagens":

| Saga | Nome | Livro |
| --- | --- | --- |
| 21 | Histórias das Linguagens de Programação | o do C#, este |
| 23 | Histórias dos Ambientes de Execução | o do .NET |

O número do volume continua por definir: enquanto isso, o texto, a capa e o documento de publicação trazem "[a verificar]".

## Consequências

- O `CLAUDE.md`, o `README.md` e a descrição do repositório trazem a coleção.
- A coleção na capa, no miolo e na ficha da KDP fica fora desta decisão e espera a [tarefa 336 do repositório central](https://github.com/danieldantasdev/claude-code-vertical_marketplace-skills-agents-hooks_personal-toolkit_github-actions_posix-sh-2024/issues/336).
- O que o ADR004 decidiu sobre a capa e a pasta dela continua valendo.
