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
| Agrupamento | O trabalho de juntar coisas em grupos do mesmo tamanho, até não dar para completar mais nenhum | |
| Algarismo | Cada um dos dez sinais com que escrevemos os números, de 0 a 9, e as formas indianas de que eles vieram. Quando o livro fala em nove algarismos, conta os de 1 a 9; o 0 é o sinal da casa vazia | dígito, cifra |
| Andar | Cada nível, quando se fazem grupos de grupos; no primeiro andar juntam-se as próprias coisas, e em cada um dos seguintes, os grupos do andar de baixo | |
| Base | O tamanho do grupo com que se conta, seja com as próprias coisas, na fala ou na escrita; é um número inteiro de 2 em diante | base dez |
| Casa | Cada lugar em que se escreve uma quantidade, num sistema posicional ou numa coluna maia; o valor da casa é quanto ali vale uma unidade, como 60 na segunda casa dos números babilônicos | |
| Casa vazia | A casa em que a quantidade é 0. Nos números babilônicos, fica em geral sem nenhum sinal, o que cria dúvida no fim ou no meio do número; na transcrição, leva 0. Nas colunas maias, leva a concha. Nos números indianos em casas e nos nossos, leva um sinal próprio. As casas de valor maior que o da mais alta em uso podem ficar sem sinal | |
| Códice | Livro escrito à mão; neste livro, os quatro que sobraram dos maias, como o de Dresden | manuscrito (para o de Dresden) |
| Coluna maia | Pilha de casas, lida de baixo para cima, em que os livros maias escreviam quantidades de dias com pontos, barras e a concha; as casas valem 1, 20, 360, 7200 e assim por diante | número maia de base 20 |
| Concha | O sinal da casa vazia nas colunas maias | zero maia |
| Conjunto | Qualquer reunião de coisas, como um rebanho ou um monte de pedras | |
| Correspondência um a um | Ligação entre as coisas de dois conjuntos em que cada uma, de um lado e do outro, fica com uma, e só uma, do outro lado; o verbo é "combinar um a um" | bijeção, correspondência biunívoca |
| Cunha de canto | O sinal de 10 dos números babilônicos, parecido com uma ponta de seta virada para a esquerda | |
| Cunha vertical | O sinal de 1 dos números babilônicos | |
| Divisões sucessivas | O método que passa um número para uma base: divide-se por ela, divide-se cada quociente, até um deles ser 0, e leem-se os restos do último para o primeiro | divisões repetidas |
| Entalhe | Marca cortada que um relato explica, como a da faca do Estreito de Torres. É também o nome dos cortes em vara de contagem de que, numa das hipóteses, teriam vindo os sinais etruscos e, deles, os romanos | risco (para a marca que um relato explica) |
| Envelope | A bola oca de argila com fichas dentro, às vezes com marcas por fora | bula, bola de argila (depois da definição) |
| Era | A conta dos anos a partir de um marco, como a de Harsha, numa pedra da Índia, e a Saka, em inscrições do Camboja e de Sumatra; o mesmo ano escrito vale datas diferentes em eras diferentes | |
| Escrita chinesa clássica | A escrita chinesa dos números com um sinal para cada quantidade, de 1 a 9, e um para cada grupo: 10, 100, 1000 e 10 000; os sinais são quase os mesmos desde a dinastia Qin (221 a 206 a.C.) | |
| Escrita hieroglífica comum | O modo mais usual de escrever os números nos monumentos egípcios: só os sinais do 1 e das potências de dez, cada um até nove vezes, sem multiplicação nem sinais especiais | |
| Escrita numa base | A fila de casas que dá um número numa base, com quantidades de 0 até a base menos 1 e a primeira, a da esquerda, diferente de 0; o 0 se escreve com um 0 sozinho | |
| Escrita por soma | Nos números romanos, a que só soma os valores dos sinais, como IIII e VIIII | notação aditiva |
| Escrita por subtração | Nos números romanos, a que põe um ou mais sinais menores antes de um maior, para tirá-los dele, como IV, IX e IIX | notação subtrativa, princípio subtrativo |
| Escrita regular | Nas colunas maias, a que leva a segunda casa só até 17, porque 18 vintes já passam para a casa de 360, e não tem concha no alto, salvo a do 0, que é uma concha sozinha | |
| Escrita única | O resultado de que, em cada base, todo número de 1 em diante tem uma escrita, e só uma | unicidade da representação |
| Estilete | A haste de escrever na argila | |
| Ficha | Pecinha, em geral de argila e quase sempre com 1 a 3 centímetros, achada em sítios arqueológicos do Oriente Médio; na segunda metade do quarto milênio a.C. (de 3500 a 3001 a.C.), servia para contar | token (salvo na definição, em itálico) |
| Ficha complexa | Ficha com linhas, furos ou outros enfeites | |
| Ficha simples | Ficha lisa, como a esfera e o cone | |
| Hierática | A escrita egípcia à mão, usada no papiro, com um sinal próprio para cada quantidade, de 1 a 9, de unidades, de dezenas, de centenas e de milhares | |
| Hieroglífica | A escrita egípcia feita de desenhos, a das paredes e dos monumentos; nos números, um sinal para o 1 e um para cada potência de dez, até o milhão, repetidos até nove vezes | |
| Hipótese | Explicação proposta para um achado, quando o achado, sozinho, não basta para prová-la; leva o nome de quem a propôs, quando uma fonte o traz | teoria (para o que ainda não está provado) |
| Marca | A impressão deixada na argila por uma ficha, um dedo ou um estilete, por fora de um envelope ou numa tabuleta numérica; na escrita protocuneiforme, a marca que vale um número é um sinal | |
| Mesma quantidade | O que dois conjuntos têm quando há uma correspondência um a um entre eles | |
| Número | A quantidade, seja qual for a escrita | |
| Número abstrato | O número separado da coisa contada, que serve para qualquer coisa; as fontes discordam sobre quando ele surgiu | |
| Número primo | Número inteiro maior que 1 que só se divide, sem deixar resto, por 1 e por ele mesmo | |
| Números brami | Os números da escrita brami, a dos editos de Ashoka: um sinal para cada unidade, um para cada dezena, o de 100 e o de 1000, sem casas | algarismos brami |
| Números babilônicos | Os números de base 60 escritos em casas, com a cunha vertical e a cunha de canto; o nome é deste livro e lembra o período babilônico antigo, o da maioria dos textos com eles, mas as provas mais antigas de uso regular são de antes, da época Ur III | |
| Passar uma casa | Num sistema posicional de uma base só, levar a quantidade de cada casa para a casa vizinha, à esquerda, o que multiplica o número pela base | andar uma casa ("andar" é o nível de um grupo) |
| Potência | O resultado da multiplicação de fatores iguais, que são números inteiros de 2 em diante, como 100, que é 10 × 10. Com um fator só, é o próprio fator. Na contagem, é o tamanho do grupo de um andar, quando todos os andares usam a mesma base | |
| Protocuneiforme | A primeira fase da escrita cuneiforme, como se chama a escrita da Mesopotâmia feita de traços em forma de cunha; é a das tabuletas de Uruk de cerca de 3350 a 3000 a.C. | |
| Quociente | Na divisão com resto, a quantidade de grupos que se completam | |
| Resto | O que não completa um grupo | resíduo, sobra (o substantivo; o verbo "sobrar" vale) |
| Risco | Cada marca cortada no osso de Ishango ou em achado parecido, sem relato de quem a fez; sozinho, não prova que alguém contou. A marca que um relato explica é um entalhe. Nos algarismos da Índia, risco é outra coisa: o traço, em pé ou deitado, com que se escreviam o 1, o 2 e o 3, e o que se juntava ao sinal de 100 para escrever 200 e 300 | sinal (para a marca que não se sabe se é número) |
| Selo cilíndrico | Rolinho gravado que se rolava sobre a argila para deixar nela o seu desenho | |
| Sinal | Cada marca usada para escrever um número, em qualquer sistema de numeração | símbolo (para a marca que escreve um número) |
| Sistema aditivo | Sistema de numeração em que o valor do número escrito é a soma dos valores dos seus sinais, e cada sinal vale sempre o mesmo, esteja onde estiver | |
| Sistema de numeração | As regras para escrever os números | sistema numérico |
| Sistema multiplicativo | Sistema de numeração em que se escreve quantos há de cada grupo ao lado do sinal do grupo, com as unidades sozinhas, e se somam os valores das partes, como no chinês. O grupo de que não há nenhum não precisa ser escrito, e a quantidade 1 pode faltar ao lado do sinal do grupo | sistema híbrido |
| Sistema posicional | Sistema de numeração em que o número se escreve em casas, cada casa tem um valor, e o valor de um sinal depende da casa em que ele está | notação posicional |
| Tabuleta numérica | Pedaço achatado de argila só com impressões de selo e números, sem sinal que diga o que foi contado | tabuleta impressa |
| Transcrição | O número antigo passado para os nossos algarismos, sem mudar de base; num sistema posicional de uma base só, salvo a base 10, leva dois-pontos entre as casas, como 1:15 na base 60 | |
| Valor da posição | Quanto vale um sinal na casa em que está: o que ele vale sozinho multiplicado pelo valor da casa | valor posicional, valor relativo |
