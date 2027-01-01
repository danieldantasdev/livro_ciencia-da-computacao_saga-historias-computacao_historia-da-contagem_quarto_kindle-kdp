# livro_ciencia-da-computacao_saga-historias-computacao_historia-da-contagem_quarto_kindle-kdp

Ciência da Computação › Coleção A origem › Saga Histórias da Computação: A História da Contagem: do osso de Ishango aos algarismos da Índia (Quarto, Kindle KDP, pt-BR)

O que o livro é, para quem e com que capítulos está na [especificação do livro](documentacoes/especificacoes/especificacao-do-livro.md), e as datas de entrega, no [sumário](documentacoes/sumario.md).

## Para quem é

Para o leitor curioso, que gosta de história e de ciência e não tem formação em matemática nem em computação; o estudante também acompanha. Basta saber as quatro operações com números inteiros. O livro mostra por que escrevemos os números como escrevemos e o que havia antes.

## Como começar

**Para ler:** o livro está escrito, mas ainda não foi publicado na Amazon. Cada versão lançada traz o EPUB e o PDF na página de [releases](../../releases), com o que já estava pronto naquela data; a primeira, a v0.1.0, traz só as páginas iniciais. A partir da v0.6.0 há dois EPUBs: o que termina em `-com-capa` é o de ler, e o outro é o que vai à Amazon.

**Para gerar o livro:** com o [Quarto](https://quarto.org/docs/get-started/) instalado e, para o PDF, uma instalação de LaTeX, como a do comando `quarto install tinytex`, rodar dentro de `codigos-fontes/`:

```sh
quarto render --to epub    # EPUB em _book/
quarto render --to pdf     # PDF em _book/
quarto preview             # pré-visualiza com recarga automática
```

**Para conferir o texto:** o CI gera o livro e roda as conferências em cada PR. Na máquina, elas pedem um clone do [repositório central](https://github.com/danieldantasdev/claude-code-vertical_marketplace-skills-agents-hooks_personal-toolkit_github-actions_posix-sh-2024) e rodam na raiz deste repositório:

```sh
sh <clone-do-central>/codigos-fontes/testes-de-livro/executar-conferencias.sh . todas
```

**Para contribuir:** começar pelo [CONTRIBUTING.md](CONTRIBUTING.md) e pelas regras de texto do [PADROES.md](PADROES.md). O conteúdo tem todos os direitos reservados, como diz a [licença](LICENSE).

## Situação das versões

| Versão | Tema | Situação |
| --- | --- | --- |
| v0.1.0 | Estrutura inicial | lançada |
| v0.2.0 | Parte I | lançada |
| v0.3.0 | Parte II | lançada |
| v0.4.0 | Parte III | lançada |
| v0.5.0 | Apêndices | lançada |
| v0.6.0 | Leitura final | em andamento |
| v0.7.0 | Rascunho na KDP | a fazer |
| v0.8.0 | Publicação em produção | a fazer |

## Fluxo de trabalho

1. Toda mudança começa por uma tarefa (issue) no GitHub Project deste repositório.
2. A branch segue `{tipo}/{resumo}/{número-da-issue}`.
3. Commits no formato `{tipo}({escopo}): mensagem no presente`.
4. O PR leva `Closes #N`.

Detalhes em [CONTRIBUTING.md](CONTRIBUTING.md).

## Documentação do projeto

| Arquivo | Para quê |
| --- | --- |
| [CONTRIBUTING.md](CONTRIBUTING.md) | Como contribuir: tarefa, branch, commit, PR e merge |
| [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) | Código de conduta |
| [SECURITY.md](SECURITY.md) | Como relatar falhas de segurança |
| [SUPPORT.md](SUPPORT.md) | Onde pedir ajuda |
| [GOVERNANCE.md](GOVERNANCE.md) | Como as decisões são tomadas |
| [MAINTAINERS.md](MAINTAINERS.md) | Quem mantém o projeto |
| [ROADMAP.md](ROADMAP.md) | Direção do projeto |
| [CHANGELOG.md](CHANGELOG.md) | Histórico de mudanças por versão |
| [documentacoes/registros-de-decisao-de-arquitetura](documentacoes/registros-de-decisao-de-arquitetura/README.md) | Registros de decisão de arquitetura |
| [documentacoes/glossario.md](documentacoes/glossario.md) | Os termos do projeto, uma palavra por ideia |
| [documentacoes/diagramas](documentacoes/diagramas/README.md) | Os diagramas de arquitetura, em Mermaid, com a data da última conferência |
| [PADROES.md](PADROES.md) | A régua de qualidade e as regras de código ou de texto |
| [LICENSE](LICENSE) | Licença |
