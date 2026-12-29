# Glossário

Uma palavra para cada ideia. O agente usa estes termos em código, textos, tarefas e PRs, e a skill `documentacao-manter-glossario` registra os novos. Um termo novo entra quando uma entrevista ou uma revisão o fixa; um termo trocado fica em "Evitar". Os termos comuns a todos os repositórios (tarefa, spec, entrevista, retrospectiva) estão no [glossário do repositório central](https://github.com/danieldantasdev/claude-code-vertical_marketplace-skills-agents-hooks_personal-toolkit_github-actions_posix-sh-2024/blob/main/documentacoes/glossario.md).

| Termo | O que é | Evitar |
| --- | --- | --- |
| Diagrama de arquitetura | Desenho em Mermaid, em `documentacoes/diagramas/`, que documenta o projeto (processo, estrutura, trocas, estados, dados, linha do tempo); não é a figura do miolo do livro (ADR012 do repositório central) | figura (essa é a do miolo), esquema, mapa |
| Figura | Imagem do miolo do livro, com legenda, fonte e texto alternativo | diagrama (esse é o de arquitetura) |
| Diagrama de contexto | Diagrama de arquitetura que mostra o repositório e quem fica ao redor dele: pessoas e outros sistemas (C4 nível 1) | visão geral (como tipo) |
| Diagrama de contêineres | Diagrama de arquitetura que mostra as peças por dentro do repositório e como se ligam (C4 nível 2) | diagrama de componentes |
| Diagrama de processo | Diagrama de arquitetura que mostra um fluxo, com os passos e os pontos de decisão | diagrama de negócio, fluxograma (sozinho) |
| Diagrama de sequência | Diagrama de arquitetura que mostra quem fala com quem, em que ordem, numa troca | diagrama de interação |
| Diagrama de estados | Diagrama de arquitetura que mostra os estados de uma coisa e as passagens entre eles | máquina de estados |
| Diagrama de dados | Diagrama de arquitetura que mostra como os dados andam ou se relacionam | modelo de dados |
| Linha do tempo | Diagrama de arquitetura que mostra o que vem quando: milestones, versões e roadmap | cronograma |
| Última conferência | Linha de cada arquivo de diagrama, com a data (AAAA-MM-DD) em que alguém releu o desenho contra o código | data de atualização |
| Duas leituras | Forma de escrever a matemática do livro em que o trecho se entende com a parte formal (definição, teorema, demonstração) e também sem ela, pela imagem, pelos números e pelo "Em outras palavras" | versão simplificada, resumo para leigos |
| Sumário | O `documentacoes/sumario.md`: as milestones do livro, o que cada uma entrega e até quando | calendário do livro |
| Plano das figuras | O `documentacoes/plano-das-figuras.md`: cada figura, decidida antes do desenho | roteiro de imagens |
| Plano de lançamento | O `documentacoes/plano-de-lancamento.md`: o que fazer antes, no dia e depois da publicação | plano de marketing |
