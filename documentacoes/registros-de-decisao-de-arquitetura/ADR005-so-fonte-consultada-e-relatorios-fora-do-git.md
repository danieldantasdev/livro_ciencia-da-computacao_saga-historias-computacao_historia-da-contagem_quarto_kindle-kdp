# ADR005: só entra fonte consultada, e os relatórios com citações ficam fora do git

- **Situação:** Aceito
- **Data:** 2026-12-29
- **Tarefa:** #1

## Contexto

O livro trata de achados antigos, sobre os quais há muita afirmação repetida sem prova, a começar pelo osso de Ishango. Parte da bibliografia só existe em livro impresso ou em página que recusou o acesso. O levantamento das fontes de cada capítulo traz trechos copiados delas, que têm direitos de terceiros, e o repositório é público.

## Opções consideradas

Para o que entra no livro:

1. **Citar também a obra que outra fonte cita, sem consultá-la:** a bibliografia fica maior, mas o livro repete o erro de quem citou primeiro.
2. **Citar só o que foi consultado e contar ao leitor o que falta ou se discute:** algumas perguntas ficam sem resposta no livro, e o leitor sabe quais.

Para os relatórios do levantamento:

1. **No repositório, completos:** ficam guardados e à vista de toda sessão, mas publicam trechos de terceiros, que continuam no histórico do git mesmo depois de apagados.
2. **Completos só na máquina do autor, e resumidos na issue-mãe:** nada de terceiros é publicado, mas a cópia completa depende dessa máquina.

## Decisão

A opção 2 nos dois casos. Fonte não consultada fica marcada como "não li" na [especificação do livro](../especificacoes/especificacao-do-livro.md) e não entra no `referencias.bib`. Quando as fontes discordam, o capítulo conta a divergência, com quem defende cada lado. Os relatórios completos ficam em `documentacoes/especificacoes/relatorios-de-fontes/`, pasta que o `.gitignore` deixa de fora, e a versão sem as citações está em comentários da [issue-mãe](https://github.com/danieldantasdev/livro_ciencia-da-computacao_saga-historias-computacao_historia-da-contagem_quarto_kindle-kdp/issues/2).

## Consequências

- O livro diz menos do que outros sobre alguns temas, e o que diz tem fonte.
- Perguntas que dependem de obra não consultada ficam em "Perguntas abertas" na especificação, até o autor conseguir a obra ou o capítulo contar a dúvida.
- O git não guarda os relatórios completos: apagar a pasta ou perder a máquina, sem cópia em outro lugar, os perde.
- Quem trabalha em outra máquina tem só os resumos e abre a fonte de novo para conferir um trecho.
