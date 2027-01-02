# Histórico de mudanças

Todas as mudanças relevantes deste projeto ficam registradas aqui. O formato segue a ideia do [Keep a Changelog](https://keepachangelog.com/pt-BR/1.1.0/), e as versões seguem o [Versionamento Semântico](https://semver.org/lang/pt-BR/).

Cada versão corresponde a uma milestone `vX.Y.Z · Tema` e a uma release no GitHub. Seções usadas: **Adicionado**, **Alterado**, **Corrigido**, **Removido**, **Obsoleto** e **Segurança**.

## [Não lançado]

### Alterado

- Regra do fato corrigido, no `PADROES.md`, depois da retrospectiva da v0.6.0: ela vale também para o nome dado a uma fonte e para a afirmação repetida com outras palavras; e, antes de igualar duas frases que divergem, manda conferir qual está certa.
- Referência a capítulo, figura, tabela, definição ou teorema: a palavra e o número são um link só ("capítulo 7"), no EPUB e no PDF; antes, em parte delas, só o número era clicável. Numa lista ("capítulos 2 e 3"), a palavra vai com o primeiro número.
- Citação: tocar nela, como em "(Chrisomalis 2003)", abre a entrada da fonte na lista de referências, no EPUB e no PDF, e ela passa a ter a cor dos links; quando há várias fontes juntas, cada uma é um link.

### Corrigido

- EPUB: títulos, índice e links usam um tom só, que se lê em fundo branco e em fundo preto; antes, no leitor que mantém a página branca no modo escuro, eles ficavam quase apagados.

## [0.6.0] · Leitura final - 2027-01-01

### Adicionado

- Capa, contracapa e lombada. A capa traz um trecho do osso de Ishango, com os riscos, sobre o 276 em algarismos da Índia. O PDF abre com a capa, e o PDF e o EPUB terminam na contracapa.
- EPUB com a capa dentro, só para ler, ao lado do que vai à KDP.

### Alterado

- Figuras: no lugar do roxo, tons da família da cor da capa, do quase preto ao creme. Os desenhos são os mesmos; só alguns quadros ganharam fundo creme.
- Títulos, índice, links e linhas das tabelas ganharam cor, da mesma família da capa; o texto corrido continua preto.
- Regras de escrita do `PADROES.md`, depois da retrospectiva da v0.5.0: a frase em que o livro fala de si só fica se vale em todos os casos, ou diz o limite; cada linha de tabela de apêndice se entende sozinha, com a pessoa, o lugar, a era e o dono da data; e a releitura da frase vizinha inclui a linha seguinte da tabela.
- Prefácio: a regra das fontes agora se limita aos capítulos e diz que o texto avisa quando a conclusão é do autor ou o exemplo é inventado; e a história começa com quem conta quantidades para as quais não tem palavra própria, e não com quem não tem palavra nenhuma.
- Apêndice "Linha do tempo": as linhas que dependiam de outra, ou que não diziam a pessoa, o lugar ou o objeto, foram completadas; e o ano 346 das placas de Mankani aparece ao lado da data convertida, que a linha dava como a escrita nelas.
- Apêndices "Glossário" e "Fontes": as frases sobre o que eles trazem agora dizem o limite: os principais termos, e não todos; o nome de quem defende cada lado, quando a fonte o traz; e que tabuletas e inscrições não contam como obra não consultada.
- "Da argila à escrita" e "Os algarismos da Índia": duas frases que afirmavam um fato sem fonte agora dizem só o que as datas e a carta de Severo Sebokht mostram, e o elogio da carta volta a ser às contas, e não aos sinais.
- "O osso de Ishango", "Quantos de cada" e "O vinte dos maias": uma conclusão do autor é dita como tal, e dois avisos de obra não consultada, que faltavam, entraram.
- "Os sinais que se somam": a origem dos sinais romanos é contada uma vez só, com as três respostas uma depois da outra; antes, o texto dizia duas vezes o que Mommsen e Chrisomalis defendem.
- "De uma base para outra" e a linha do tempo: a tabuleta M. 7857, de Mari, ganhou a data, com a ficha de um catálogo digital como fonte.
- "O osso de Ishango": o texto agora diz o que é o carbono 14 e como ele dá uma idade, com uma fonte nova.
- Glossário: entra o termo "Entalhe"; "Risco" diz também o que a palavra quer dizer nos algarismos da Índia; e "Base", "Sinal" e "Sistema de numeração" remetem também ao capítulo em que aparecem primeiro.
- Regra das obras não consultadas, no `PADROES.md`: tabuletas, inscrições, leis e outros textos antigos sem autor conhecido não contam como obra, como o apêndice "Fontes" já dizia.
- Índice: as três partes agora aparecem como "Parte I · Contar sem escrever", no EPUB, no PDF e nos marcadores do PDF; antes, o sumário do PDF trazia só "I.", e o EPUB e os marcadores, nenhum número.
- A terceira parte passa a se chamar "Dez sinais bastam", porque o sinal da casa vazia também conta; antes, era "Nove algarismos bastam".
- "A coleção deste livro": a coleção, a saga e o volume aparecem com o número, e o volume, com o título e o subtítulo do livro, no lugar do assunto dele.

### Corrigido

- PDF: no sumário e nos marcadores, o Prefácio, "A coleção deste livro", os Agradecimentos, "Sobre o autor" e as Referências abriam a página errada.
- "A posição muda o valor": a ideia de deixar o lugar dizer o valor volta nas varetas da China, com os maias, em Mari e na Índia, e não só duas vezes.
- "Os algarismos da Índia" e a linha do tempo: a inscrição de Shergadh é de entre 790 e 792, porque a mesma edição a converte de dois modos; as respostas sobre a origem dos números brami são chamadas de hipóteses; e o resumo, um gabarito e o apêndice "Fontes" limitam a dúvida sobre quem inventou a escrita em casas à que usa os algarismos da Índia; antes, ela valia para toda escrita em casas de base 10.
- "De uma base para outra": o texto diz que Chambon não data a tabuleta M. 8613 e traz a época que ele dá aos documentos com a escrita própria de Mari e de outros lugares; e diz que a faixa de anos da M. 7857 é a do catálogo.
- "O osso de Ishango": a página sobre o carbono 14 ganhou a data; a idade do osso de Border Cave é escrita na mesma ordem da linha do tempo; e o texto de 2026 é chamado de trabalho de congresso, como no apêndice "Fontes".
- "Contar em grupos": a região do sumério é o Oriente Médio, o nome usado no resto do livro.

## [0.5.0] · Apêndices - 2026-12-31

### Adicionado

- Apêndice "Linha do tempo": as principais datas da história, da época do osso de Ishango à compra do Códice de Dresden, e as dos achados e estudos, cada uma com o capítulo que a conta, a fonte e, quando as fontes discordam, de quem é a data e as principais discordâncias.
- Apêndice "Glossário": os 52 termos do livro, em ordem alfabética, com o capítulo que explica cada um.
- Apêndice "Fontes": os tipos de fonte, as mais citadas em cada capítulo, como conferir uma data e as perguntas que as fontes não responderam.
- Conferências de texto `glossario` e `apendices` em cada PR: as dez agora estão ligadas.

### Alterado

- Prefácio, na versão final: diz que os nossos algarismos descendem dos da Índia, sem afirmar que a escrita em casas nasceu ali; que a hipótese leva o nome de quem a propôs quando uma fonte o diz; que o texto conta as principais discordâncias entre os estudiosos, e não todas; que as fontes discordam sobre como o sessenta chegou à hora; e que o 276 reaparece em várias escritas.
- Regra da hipótese, no `PADROES.md`: ela leva o nome de quem a propôs quando uma fonte o diz, como já fazia o capítulo "Contar em grupos". O capítulo "O osso de Ishango" agora diz o mesmo.
- Glossário do projeto: definições mais exatas nos casos extremos, como as de base, potência e sistema multiplicativo, e o termo "Número primo".
- Regras de escrita do `PADROES.md`, depois da retrospectiva da v0.4.0: reler a frase vizinha da que foi inserida, movida ou cortada, para nenhum pronome perder a referência; testar nos casos extremos também a frase do texto que vale para todo número, toda base ou todo sistema; e levar o fato corrigido também à especificação, ao glossário, ao plano das figuras, ao CHANGELOG e às notas da bibliografia.
- O tamanho de toda base agora se escreve com algarismos, como em "base 10", também na especificação: "Quantos de cada" e "Os algarismos da Índia" traziam "base dez". A grafia por extenso entrou em "Evitar" no glossário.

### Corrigido

- Em "A posição muda o valor", a data da tabuleta NBC 7344 agora é dita como a de um período; em "Os algarismos da Índia", o texto avisa que a cópia da inscrição de Gwalior foi reconhecida por máquina e conta que 605 era, em 2009, o ano geralmente aceito para a pedra do Camboja, e não só o de Chrisomalis.
- Data da consulta que faltava em quatro fontes: o livro de Barrus e Clark, em "Contar em grupos"; a ficha da tabuada do Metropolitan Museum, em "A posição muda o valor"; a gramática de Bolles, em "O vinte dos maias"; e a edição da pedra de Kota Kapur, em "Os algarismos da Índia".

## [0.4.0] · Parte III - 2026-12-31

### Adicionado

- Capítulo "De uma base para outra", o primeiro da parte "Nove algarismos bastam": passar um número de base por divisões sucessivas e voltar, a partir do engano de um escriba de Mari, a demonstração de que as divisões terminam e dão a escrita certa, a de que em cada base essa escrita é única, quantos sinais uma base pede e o dez como escolha em Pascal e em Caramuel, com uma figura, exemplos e exercícios com gabarito.
- Capítulo "Os algarismos da Índia", que fecha a parte "Nove algarismos bastam" e o livro: o 276 da pedra de Pehowa, ler números brami e escrita em casas, que sinais ficaram e quais saíram, os riscos que viraram o 2 e o 3, as datas mais antigas e a placa contestada de Mankani, e o que se discute sobre a origem, com duas figuras, exemplos e exercícios com gabarito.
- "Divisões sucessivas", "Escrita numa base", "Escrita única" e "Quociente" no glossário, como o capítulo "De uma base para outra" os usa.
- "Era" e "Números brami" no glossário, como o capítulo "Os algarismos da Índia" os usa.

### Alterado

- Definição de "Casa vazia" no glossário: diz também que ela leva um sinal próprio nos números indianos em casas e nos nossos.
- Definição de "Transcrição" no glossário: os dois-pontos separam as casas de qualquer sistema posicional de uma base só, salvo a base 10, e a base 60 fica como exemplo.
- Regras de escrita do `PADROES.md`, depois da retrospectiva da v0.2.0 e da v0.3.0: manter a ressalva da fonte na paráfrase, provar cada "sempre", "nunca", "nenhum" e "só", não pedir no exercício uma resposta que o capítulo já traz pronta, avisar do mesmo jeito que uma obra não foi consultada, dar destino a cada divergência entre as fontes, contar por grupo os sinais repetidos de uma figura e testar definição, teorema e gabarito nos casos extremos.
- Contas dos elementos das figuras de "Contar em grupos", "Os sinais que se somam" e "A posição muda o valor" no plano das figuras, agora por grupo de sinais, e o motivo de uma exceção de "Quantos de cada".
- Avisos de obra não consultada, ou consultada só em parte, nos capítulos 1 a 8: agora com a mesma frase, logo depois do fato, na primeira vez que o capítulo usa a obra.
- Exercícios que pediam uma resposta já pronta no capítulo, trocados por casos novos, com o gabarito: 1 e 4 de "Contar sem números", 1 e 4 de "O osso de Ishango", o 5 de "Contar em grupos", 1 e 4 de "Da argila à escrita", a segunda pergunta do 3 de "Os sinais que se somam" e a última pergunta do 4 de "Quantos de cada" e do 3 de "O vinte dos maias".
- "Quantos de cada" conta mais uma divergência: se os números das varetas foram também uma escrita, como diz Chrisomalis, ou só entraram nas páginas a partir do século X, como diz Chemla.

### Corrigido

- Frases dos capítulos 2 a 8 que diziam mais do que a fonte: agora com o "cerca de", o autor ou o limite de época que ela traz.
- Definição da escrita regular maia, em "O vinte dos maias" e no glossário: agora vale também para o 0, escrito com uma concha sozinha.

## [0.3.0] · Parte II - 2026-12-30

### Adicionado

- Capítulo "Da argila à escrita", o primeiro da parte "Escrever o número": as fichas, os envelopes e as tabuletas de argila da Mesopotâmia, o que se aceita e o que se discute sobre a passagem deles à escrita, o sinal que mudava de valor com a coisa contada e a discussão sobre o número abstrato, com uma figura, exemplos e exercícios com gabarito.
- Capítulo "Os sinais que se somam": ler e escrever números egípcios e romanos, o que é um sistema aditivo, a demonstração de que um número hieroglífico gasta tantos sinais quanto a soma dos nossos algarismos, até onde isso vale, o que as inscrições mostram sobre IIII e IV e o que se discute sobre a origem dos sinais romanos, com duas figuras, exemplos e exercícios com gabarito.
- Capítulo "A posição muda o valor": ler e escrever números babilônicos na base 60 a partir de uma tabuada do 5 de argila, o que é um sistema posicional, a demonstração de que passar uma casa para a esquerda multiplica o número por 60, a dúvida que a casa vazia cria, para que esses números serviam e o que se discute sobre a origem deles, com quatro figuras, exemplos e exercícios com gabarito.
- Capítulo "Quantos de cada": ler e escrever números na escrita chinesa clássica a partir das 164 raposas de um casco de tartaruga, o que é um sistema multiplicativo, por que o grupo que falta não cria dúvida, como se passa de dez mil, a mesma ideia na fala e o que se discute sobre as varetas de calcular, com quatro figuras, exemplos e exercícios com gabarito.
- Capítulo "O vinte dos maias": ler e escrever quantidades de dias com pontos, barras e a concha a partir da tabela de Vênus do Códice de Dresden, por que a terceira casa vale 360 e não 400, o que se contava com essas colunas, como se dizia o 400 na fala e o que se discute sobre a posição entre os maias, com quatro figuras, exemplos e exercícios com gabarito.
- "Envelope", "Estilete", "Ficha", "Ficha complexa", "Ficha simples", "Marca", "Número abstrato", "Protocuneiforme", "Selo cilíndrico" e "Tabuleta numérica" no glossário, como o capítulo "Da argila à escrita" os usa.
- "Escrita hieroglífica comum", "Escrita por soma", "Escrita por subtração", "Hierática" e "Hieroglífica" no glossário, como o capítulo "Os sinais que se somam" os usa.
- "Casa vazia", "Cunha de canto", "Cunha vertical", "Números babilônicos", "Passar uma casa" e "Transcrição" no glossário, como o capítulo "A posição muda o valor" os usa.
- "Escrita chinesa clássica" no glossário, como o capítulo "Quantos de cada" a usa.
- "Códice", "Coluna maia", "Concha" e "Escrita regular" no glossário, como o capítulo "O vinte dos maias" os usa.

### Alterado

- Definição de "Sistema aditivo" no glossário: agora diz também que cada sinal vale sempre o mesmo, esteja onde estiver.
- Definições de "Casa", "Sistema posicional" e "Valor da posição" no glossário: agora dizem que cada casa tem um valor e como ele entra na conta.
- Definição de "Sistema multiplicativo" no glossário: agora diz também que as partes se somam.
- Definições de "Casa" e "Casa vazia" no glossário: agora valem também para as colunas maias.

## [0.2.0] · Parte I - 2026-12-30

### Adicionado

- Capítulo "Contar sem números", o primeiro do livro: como se compara e se guarda uma quantidade com sementes, pedras, varetas, entalhes e partes do corpo, com a demonstração de que dois rebanhos que combinam com o mesmo monte de pedras têm a mesma quantidade, uma figura, exemplos e exercícios com gabarito.
- Capítulo "O osso de Ishango": o que o osso prova, a idade das camadas do sítio, as leituras dos riscos como jogo com números, base 12 e calendário lunar, com quem propôs cada uma e o que falta para prová-la, e o teste de 2026 com réplicas, com uma figura, exemplos e exercícios com gabarito.
- Capítulo "Contar em grupos": o que é a base, pelos grupos de dez, de vinte e de sessenta, a demonstração de que o resto é menor que o grupo e de que o resultado é um só, a potência como grupo de grupos, e o que se sabe e o que se supõe sobre a origem do dez, do vinte e do sessenta, com duas figuras, exemplos e exercícios com gabarito.
- "Conjunto" e "Mesma quantidade" no glossário, como o capítulo "Contar sem números" os define.
- "Hipótese" e "Risco" no glossário, como o capítulo "O osso de Ishango" os usa.
- "Agrupamento", "Andar" e "Potência" no glossário, como o capítulo "Contar em grupos" os usa.

### Alterado

- Definição de "Correspondência um a um" no glossário: agora vale nas duas direções, de um conjunto para o outro e de volta.
- Definição de "Base" no glossário: agora vale também para a contagem com as próprias coisas e na fala, e não só para a escrita.

### Corrigido

- No EPUB, os endereços longos das referências cabem na tela do celular, sem passar da margem.

### Removido

- Página provisória que avisava que os capítulos ainda não tinham chegado.

## [0.1.0] · Estrutura inicial - 2026-12-29

### Adicionado

- Estrutura inicial do repositório: README, CLAUDE.md, licença, guias de contribuição, conduta, segurança, suporte e governança, modelos de issue e de PR, e proteção local da `main`.
- Especificação do livro, aprovada pelo autor: público, o que o leitor aprende, recorte, nível de matemática, páginas iniciais, os dez capítulos com as fontes consultadas e as perguntas em aberto.
- Entregas do livro no sumário, da estrutura inicial à leitura final, com a tabela de versões no README e a direção no ROADMAP.
- Doze termos no glossário, da base ao valor da posição, os mesmos dos outros volumes da saga sobre a escrita dos números.
- Páginas iniciais do livro: a primeira versão do prefácio, a coleção e a saga, os agradecimentos e "sobre o autor", com um aviso provisório no lugar dos capítulos, que chegam nas próximas versões.
- No README, para quem é o livro e como lê-lo, gerá-lo e contribuir.
- No `PADROES.md`, como o conteúdo é conferido, as regras de texto que são só deste livro e as mudanças que não se desfazem com um revert.
- Registros das quatro decisões que valem para o livro inteiro: o formato, o recorte da história, o leitor e a matemática, e as fontes.
- Conferência automática, em cada PR, de que as versões do README, do ROADMAP e do sumário são as mesmas.

### Alterado

- Título do livro: "A História da Contagem", com o subtítulo "Do osso de Ishango aos algarismos da Índia", e o nome do autor por extenso na folha de rosto.
