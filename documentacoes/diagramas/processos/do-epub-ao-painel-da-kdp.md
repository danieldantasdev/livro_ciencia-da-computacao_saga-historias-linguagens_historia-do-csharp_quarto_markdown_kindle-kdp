# Do EPUB ao painel da KDP

- **Pergunta que responde:** que passos levam o EPUB do repositório até o livro à venda na Amazon KDP, e quais são do Daniel?
- **Tipo:** processo
- **Assunto:** publicação
- **Descreve:** `codigos-fontes/_quarto.yml`, `.github/workflows/publicar.yml`, `documentacoes/publicacao-kdp.md`
- **Última conferência:** 2026-12-31

```mermaid
flowchart TD
    subgraph repo["Repositório"]
        gerar["Gera o EPUB<br/>quarto render --to epub"]
    end

    subgraph daniel["Daniel"]
        previewer["Abre o EPUB no Kindle Previewer"]
        avisos{"Há avisos?"}
        leitura["Leitura final e conferências<br/>v1.5.0, tarefa #303"]
    end

    subgraph painel["Painel da KDP, Kindle eBook"]
        detalhes["Detalhes e série<br/>título, descrição, palavras-chave e categorias"]
        ia["Declaração de conteúdo gerado por IA"]
        conteudo["Conteúdo: EPUB e capa, enviados à parte"]
        previa["Prévia no visualizador do painel"]
        preco["Preço e direitos de venda"]
        rascunho["Salva como rascunho<br/>v1.4.0, tarefa #28"]
        revisao["Envia para revisão<br/>v1.6.0, tarefa #69"]
        noar(["Página no ar<br/>anota o link e o ASIN"])
    end

    gerar --> previewer
    previewer --> avisos
    avisos -->|"sim, corrige o livro por PR"| gerar
    avisos -->|não| detalhes
    detalhes --> ia
    ia --> conteudo
    conteudo --> previa
    previa --> preco
    preco --> rascunho
    rascunho --> leitura
    leitura --> revisao
    revisao --> noar
```

**Legenda:** losango é decisão. Todo passo das raias "Daniel" e "Painel da KDP" é manual: nada no repositório envia o livro à KDP, e é o `publicar.yml` que gera o EPUB, o EPUB com capa (`-com-capa` no nome, que nunca sobe ao painel) e o PDF do release, e não os anexa quando o EPUBCheck aponta erro (em `processos/da-tarefa-ao-release.md`). A ordem dos campos no painel é a do livro do .NET e não foi conferida na tela para este livro. Em dezembro de 2026, o rascunho foi salvo no painel (tarefa #28, versão v1.4.0, em 20 de dezembro), e o envio para revisão ainda não aconteceu em 30 de dezembro de 2026: é a tarefa #69. O rascunho é anterior à saga (tarefa #267), à capa e ao subtítulo (tarefa #293) adotados em dezembro de 2026: antes do envio, o Daniel envia de novo o EPUB e a capa, troca o subtítulo e a descrição e cria a série com o nome novo. Depois das correções feitas desde o rascunho, o arquivo a enviar é gerado da `main` (passo em `documentacoes/publicacao-kdp.md`), e não tirado do release v1.5.0, para levar o que for corrigido depois dele; o release v1.6.0 só sai depois da publicação. O PDF não vai ao painel.
