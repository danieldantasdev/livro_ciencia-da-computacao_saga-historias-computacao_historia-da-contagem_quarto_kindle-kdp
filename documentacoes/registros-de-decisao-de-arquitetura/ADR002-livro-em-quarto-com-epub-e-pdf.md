# ADR002: livro em Quarto, com EPUB para a KDP e PDF para leitura

- **Situação:** Aceito
- **Data:** 2026-12-29
- **Tarefa:** #1

## Contexto

O livro sai como e-book na Amazon KDP e também é lido fora dela, nas versões que o repositório lança. Tem fórmulas, demonstrações, figuras, referências cruzadas e muitas fontes citadas. Quem lê escolhe o tamanho da letra e o modo escuro, e o texto precisa acompanhar.

## Opções consideradas

1. **Quarto, com EPUB e PDF gerados do mesmo texto:** o texto fica em arquivos simples, que o git compara linha a linha; as citações, a numeração dos teoremas e as fórmulas saem prontas nos dois formatos. Pede o Quarto e o LaTeX instalados, e cada formato tem defeitos próprios para conferir.
2. **Quarto, só com o EPUB:** um formato a menos para conferir, mas quem não usa leitor digital fica sem um arquivo cômodo.
3. **Editor de texto, exportado para a KDP:** dispensa a instalação, mas a mudança não se revisa linha a linha num PR, e as conferências automáticas do repositório central não o leem.

## Decisão

Opção 1. O texto vai à KDP no EPUB sem a capa dentro, e a capa é enviada à parte; o PDF serve só para leitura. Os dois saem em cada PR, para conferência, e vão anexados a cada release. A fórmula segue o [ADR016 do repositório central](https://github.com/danieldantasdev/claude-code-vertical_marketplace-skills-agents-hooks_personal-toolkit_github-actions_posix-sh-2024/blob/main/documentacoes/registros-de-decisao-de-arquitetura/ADR016-formula-como-texto-nos-livros.md): texto no EPUB, e nunca imagem.

## Consequências

- Uma correção no texto vale para os dois formatos.
- Fórmula, tabela e figura precisam ser vistas nos dois: o que cabe no PDF pode sair cortado na tela do celular.
- O sinal antigo que nem todo leitor digital sabe mostrar entra como figura.
- O repositório é público, e qualquer pessoa pode baixar o EPUB e o PDF das releases. Isso pesa na escolha do KDP Select e do DRM, que fica para a tarefa da publicação.
- A edição impressa não está prevista; se vier, pede um ADR novo.
