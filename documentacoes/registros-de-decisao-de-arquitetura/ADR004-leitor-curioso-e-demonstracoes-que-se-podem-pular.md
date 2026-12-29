# ADR004: o leitor curioso vem primeiro, e as demonstrações principais ficam no livro

- **Situação:** Aceito
- **Data:** 2026-12-29
- **Tarefa:** #1

## Contexto

O livro interessa a dois leitores: o curioso, que gosta de história e de ciência e não tem formação em matemática, e o estudante. Às vezes os dois pedem coisas diferentes no mesmo trecho. Além disso, resultados como o de que cada número se escreve de um só jeito em cada base só ficam garantidos com uma demonstração.

## Opções consideradas

1. **Só resultados com exemplo:** a leitura é mais leve, mas o leitor precisa acreditar no que o livro afirma, e o estudante fica sem a parte formal.
2. **Texto para o estudante, com matemática formal em primeiro plano:** é o mais completo, mas afasta quem o livro quer alcançar.
3. **Resultados com exemplo e demonstração dos principais, que se pode pular:** serve aos dois, mas cada trecho de matemática dá mais trabalho, porque precisa se entender com a parte formal e sem ela.

## Decisão

Opção 3. Quando os dois leitores pedirem coisas diferentes, vale o curioso. O livro só supõe as quatro operações com números inteiros: a potência é explicada, e nada pede programação. O que é demonstrado e o que é só mostrado com exemplo está na [especificação do livro](../especificacoes/especificacao-do-livro.md), seção "Nível de matemática".

## Consequências

- Todo trecho de matemática segue as duas leituras, com as regras da seção "Matemática" do [PADROES.md](../../PADROES.md).
- Quem revisa lê o trecho pulando a parte formal e confere que o fio não se perde.
- Toda conta e toda demonstração passam pelo `verificador-de-matematica` antes do PR.
- Assunto que peça mais do que as quatro operações fica fora do livro ou é explicado nele.
