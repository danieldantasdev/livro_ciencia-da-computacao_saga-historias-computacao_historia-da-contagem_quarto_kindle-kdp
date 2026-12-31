# Especificação do livro

- **Issue-mãe:** [#2](https://github.com/danieldantasdev/livro_ciencia-da-computacao_saga-historias-computacao_historia-da-contagem_quarto_kindle-kdp/issues/2)
- **Situação:** em andamento
- **Aprovada pelo autor em:** 29/12/2026
- **Descreve:** `codigos-fontes/index.qmd`, `codigos-fontes/colecao.qmd`, `codigos-fontes/agradecimentos.qmd`, `codigos-fontes/sobre-o-autor.qmd`, `codigos-fontes/capitulos/`, `codigos-fontes/apendices/`, `codigos-fontes/figuras/`, `codigos-fontes/_quarto.yml`

É a spec do livro: o que ele é, antes de existir capítulo. O autor a aprova antes da primeira linha de texto, e o livro que mudar muda este arquivo no mesmo PR. Cada campo marcado entre parênteses pede texto; o que não se aplica sai, com o motivo em "Decisões".

## Coleção, saga e volume

- **Coleção:** A origem
- **Saga:** Histórias da Computação
- **Volume:** Contagem e sistemas de numeração, número 1 na lista
- **Número confirmado pelo autor em:** 31/12/2026

## Público

- **Quem lê:** o leitor curioso, que gosta de história e de ciência e não tem formação em matemática nem em computação. O estudante também acompanha; quando os dois pedirem coisas diferentes, vale o leitor curioso.
- **O que o leitor quer resolver:** entender por que escrevemos os números como escrevemos e o que havia antes.
- **O que ele já sabe:** as quatro operações com números inteiros. Nada de programação.

## O que o leitor aprende

1. Explicar como se contam quantidades para as quais não há palavra própria nem sinal, e como a contagem virou escrita.
2. Distinguir o que um achado antigo prova do que é hipótese, a começar pelo osso de Ishango.
3. Ler e escrever números em sistemas antigos, como o egípcio, o babilônico e o maia.
4. Comparar um sistema em que os sinais se somam, como o egípcio, com um em que a posição muda o valor, como o nosso.
5. Explicar o que é a base de um sistema e passar um número de uma base para outra, como de 10 para 60.
6. Contar como os algarismos que usamos nasceram na Índia.

## Fora do escopo

O que fica de fora, e o que só é citado porque outro volume da saga o conta.

- O ábaco como instrumento e o cálculo com ele: volume "O ábaco". Aqui, como se conta e se escreve o número.
- A história do zero, do sinal de casa vazia ao número: volume "O zero". Aqui ele só é citado, como parte do sistema posicional.
- A chegada dos algarismos indo-arábicos à Europa: volume "Os algarismos indo-arábicos na Europa: o 'Liber Abaci', de Fibonacci". Aqui, como nasceram na Índia.
- A passagem dos algarismos pelo mundo islâmico: volume "Al-Khwarizmi e a álgebra". Aqui, só a frase final de que a notícia deles seguia para o oeste.
- O sistema binário: volume "O sistema binário de Leibniz". Aqui, a ideia de base, com o binário só citado.
- Os métodos de cálculo, os calendários e as medidas, salvo quando explicam a escrita de um número.

## Nível de matemática

As regras de como escrevê-la estão na seção "Matemática" do [PADROES.md](../../PADROES.md).

- **O que o livro mostra:** resultados com exemplo e também a demonstração dos principais, explicada passo a passo. Quem pular a demonstração não perde o fio.
- **O que o leitor já precisa saber:** as quatro operações com números inteiros. A potência é explicada no livro.
- **Notação da época:** os sinais egípcios, romanos, babilônicos, chineses, maias e indianos, ao lado do número como o escrevemos. Os sinais que nem todo leitor digital sabe mostrar entram como figura.

| Capítulo com matemática | O que é demonstrado | O que é só mostrado com exemplo |
| --- | --- | --- |
| Contar sem números | dois rebanhos que combinam um a um com o mesmo monte de pedras têm a mesma quantidade | nada; o livro usa sem demonstrar, com a fonte, que, entre dois conjuntos com fim, se cada coisa do primeiro ganhou um par só seu e algo do segundo ficou sem par, nenhuma outra ligação faz tudo combinar |
| Contar em grupos | o resto do agrupamento é menor que o grupo, e o resultado é um só | a potência, como grupo de grupos |
| Os sinais que se somam | na escrita hieroglífica comum e até 999 999, um número gasta tantos sinais quanto a soma dos nossos algarismos | a escrita romana |
| A posição muda o valor | passar uma casa para a esquerda multiplica o número por 60 | a dúvida criada pela casa vazia |
| Quantos de cada | nada | o número como soma de quantidades multiplicadas por cem, dez e um |
| O vinte dos maias | nada | a coluna maia, com casas de 1, 20 e 360 |
| De uma base para outra | as divisões sucessivas acabam, e os restos formam a escrita do número; em cada base, todo número de 1 em diante tem uma escrita, e só uma | a conta de ida e a de volta entre as bases 10 e 60 |
| Os algarismos da Índia | nada | nove algarismos e um sinal para a casa vazia bastam para qualquer número |

## Páginas iniciais

O que vem antes do primeiro capítulo, nesta ordem. A folha de rosto e o índice saem sozinhos na geração do livro; as outras são arquivos de `codigos-fontes/`. O PDF abre com a capa, antes da folha de rosto, e o PDF e o EPUB terminam na contracapa; as duas ficam em `codigos-fontes/capa/volume-1/`.

| Página | Arquivo | O que traz |
| --- | --- | --- |
| Prefácio | `index.qmd` | a pergunta que o livro responde, por que o autor o escreveu (só com o que ele disser), a saga e o que o livro conta, a regra das fontes, como os capítulos se organizam e o que o leitor precisa saber antes |
| A coleção deste livro | `colecao.qmd` | a coleção, a saga e o volume, cada um com o seu número, o volume com o título e o subtítulo do livro, e as sagas da coleção |
| Agradecimentos | `agradecimentos.qmd` | a parte igual em todos os livros e a deste livro, com os nomes conferidos pelo autor |
| Sobre o autor | `sobre-o-autor.qmd` | o texto dos outros livros do autor, com a saga deste e sem o número do volume |

## Partes e capítulos

Um bloco por capítulo, na ordem de leitura. Nas fontes, dar a chave do `referencias.bib` ou o endereço e dizer o que cada uma sustenta e se foi lida; a lida em parte diz qual parte, e a não lida fica marcada como "não li". O agente `pesquisador-de-fontes` faz esse levantamento.

### Parte: Contar sem escrever

#### Capítulo: Contar sem números

- **Objetivo:** explicar como se compara e se registra uma quantidade com pedras, varetas, entalhes e partes do corpo, quando não há palavra própria nem sinal para ela.
- **Fontes:**
  - [A. C. Haddon (org.), relatório da expedição de Cambridge ao Estreito de Torres, v. IV, 1912](https://archive.org/details/reportsofcambrid04hadd): lida em parte (prefácio, carta geográfica do estreito e pp. 199 e 232–235). Duas palavras para números, a contagem pelo corpo e o feixe de varetas, um deles com 92.
  - [Barry Craig, "Tally Systems of the Upper Sepik and Central New Guinea", 2010](https://uscngp.com/s/17-02-TallySystems.pdf): lida. A contagem pelo corpo, com voltas de 18 a 68 posições na Austrália e na Nova Guiné, segundo a tese de Lean, e a de 27 dos oksapmins.
  - [Pierre Pica e outros, "Exact and Approximate Arithmetic in an Amazonian Indigene Group", 2004](https://hal.science/hal-00206219v1/document): lida, na cópia que os autores depositaram. Os mundurucus têm palavras próprias de 1 a 5; as de 3, 4 e 5 são aproximadas.
  - [Véronique Izard e outros, "Exact Equality and Successor Function", 2008](https://dash.harvard.edu/server/api/core/bitstreams/7312037c-bc72-6bd4-e053-0100007fdf3b/content): lida em parte (resumo e seção 5). Os mundurucus usam a correspondência um a um por conta própria.
  - [Michael C. Frank e outros, "Number as a cognitive technology", 2008](https://languagelog.ldc.upenn.edu/nll/?p=341): lida em parte (só o resumo, transcrito em outra página). Os pirahãs não têm palavra para quantidade exata e acertam a correspondência, salvo quando a tarefa pede memória.
  - [Universidade de Miami, nota sobre o estudo de Caleb Everett e Keren Madora, 2012](https://www.sciencedaily.com/releases/2012/02/120221104037.htm): lida. O resultado contrário: a correspondência falhou acima de dois ou três. O artigo ficou "não li".
  - [Michael C. Frank e outros, "Verbal interference suppresses exact numerical representation", 2012](https://saxelab.mit.edu/wp-content/uploads/2018/11/FFLSG-cogpsych-inpress.pdf): lida em parte (pp. 74–80). Os autores do estudo de 2008 contam o que Gordon concluiu e o que eles acharam; é a fonte que o capítulo cita, no lugar do resumo de 2008.
  - [Helen Pearson, "Tribe without names for numbers cannot count", Nature, 2004](https://www.nature.com/news/2004/040816/full/news040816-10.html): lida em parte. O teste de Gordon com os pirahãs; o artigo dele ficou "não li".
  - [Ted Gibson, "The relationship between culture and cognition / language", 2016](https://tedlab.mit.edu/culture_cognition.html): lida em parte (a seção sobre os pirahãs). A resposta do laboratório ao estudo de 2012.
  - [A. Leo Oppenheim, "On an Operational Device in Mesopotamian Bureaucracy", 1959](https://urkesh.org/attach/Oppenheim1958.pdf): lida. A lembrança do empregado que, em Nuzi, por volta de 1928–29, guardou uma pedrinha para cada galinha comprada.
  - [Charlton T. Lewis e Charles Short, *A Latin Dictionary*, verbete "calculus"](https://atlas.perseus.tufts.edu/dictionaries/entry/urn:cite2:scaife-viewer:dictionary-entries.atlas_v1:lat.ls.perseus-eng2-n6210): lida em parte (o verbete). A pedrinha usada para fazer contas dava nome à própria conta. O ano, 1879, está [na página da Universidade de Chicago](https://lib.uchicago.edu/efts/PERSEUS/Reference/lewisandshort.html).
  - [Dicionário Priberam, verbete "dugongo", sem autor nem data](https://dicionario.priberam.org/dugongo): lida. O que é um dugongo.
  - [Dicionário Priberam, verbete "cálculo"](https://dicionario.priberam.org/c%C3%A1lculo): lida em parte (a origem). A palavra portuguesa vem do latim *calculus*.
  - [Georg Cantor, *Contributions to the Founding of the Theory of Transfinite Numbers*, tradução de 1915](https://archive.org/details/contributionstof00cant): lida em parte (prefácio e pp. 75 e 85–88). A definição de conjuntos equivalentes pela correspondência um a um, e a afirmação de que dois conjuntos têm a mesma quantidade quando são equivalentes, e só nesse caso.
  - [Ted Sundstrom, *Mathematical Reasoning: Writing and Proof*, seção 9.1, 2021](https://gvsuoer.github.io/sundstrom-textbook/S_finitesets.html): lida em parte (o corolário 9.8, as definições e o exemplo dos ímpares). Um conjunto com fim não combina, um a um, com uma parte menor dele, e o nome *bijeção*. Só para conferir e citar.
- **Exemplo ou figura:** o exemplo principal é o dos mundurucus, que têm poucas palavras para números, a maioria aproximada, e usam a correspondência um a um por conta própria. Para mostrar a ideia, um pastor guarda uma pedra para cada ovelha que sai e, na volta, sabe se falta alguma sem dizer nenhum número; o texto avisa que a cena é inventada e traz ao lado o caso real das galinhas de Nuzi, contado por Oppenheim. Figura: ovelhas e pedras ligadas uma a uma, com uma pedra sobrando.
- **Matemática:** demonstra que dois rebanhos que combinam, um a um, com o mesmo monte de pedras têm a mesma quantidade.

| Conceito | Imagem (tipo) | O que o leitor precisa saber antes |
| --- | --- | --- |
| Correspondência um a um | grafo: cada ovelha ligada a uma pedra | nada |

#### Capítulo: O osso de Ishango

- **Objetivo:** separar o que o osso prova do que é hipótese sobre os riscos dele.
- **Fontes:**
  - [Jean de Heinzelin, *Les fouilles d'Ishango*, 1957](https://biblio.naturalsciences.be/rbins-publications/institut-des-parcs-nationaux-du-congo/exploration-du-parc-national-albert-exploratie-van-het-nationaal-albert-park-mission-zending-j-de-heinzelin-de-braucourt-1950/2-1957-mission-zending-j-heinzelin-de-braucort-1950-les-fouilles-dishango): lida em parte (entre elas, as pp. 16–19 e 64–75). O achado, a quantidade de riscos em cada grupo, a data que ele adotou e a admissão de que nada prova a leitura numérica.
  - [Museu de Ciências Naturais da Bélgica, folheto "Have you heard of Ishango?", sem data impressa](https://www.naturalsciences.be/file/cc73d96153bbd5448a56f19d925d05b1379c7f21/369895724a871d793f603e27d8e31fae74fdbf13/inst_202403_brochure_ishango_en_fv.pdf): lida. O objeto, as camadas de 20 a 25 mil anos e o resumo das hipóteses.
  - [Steve Koppes e Louise Lerner, "Carbon-14 Dating, Explained", Universidade de Chicago, 2023](https://news.uchicago.edu/explainer/what-is-carbon-14-dating): lida. O que é o carbono 14 e como ele dá uma idade.
  - [Isabelle Crevecoeur e outros, artigo sobre Ishango na PLoS ONE, 2014](https://journals.plos.org/plosone/article?id=10.1371/journal.pone.0084652): lida em parte (a descrição do sítio e o suplemento S2.2). As datas medidas em conchas e em cascas de ovo de avestruz.
  - [Daniel Rosenberg, "Marking Time", 2007–2008](https://cabinetmagazine.org/issues/28/rosenberg.php): lida. O "jogo aritmético" de de Heinzelin, o calendário lunar de Marshack e a crítica ao método. Não se usa para datas nem para contagens.
  - [Vladimir Pletser, "Does the Ishango Bone Indicate Knowledge of the Base 12?", 2012](https://arxiv.org/pdf/1204.1019): lida. A hipótese da base 12 e a dúvida nos grupos do meio.
  - [Lloyd A. Courtenay, projeto QUANTA, 2024](https://quanta.eva.mpg.de/?p=974): lida. As interpretações ainda não têm apoio em dados; o osso foi examinado ao microscópio em abril de 2024.
  - [Colin Barras, reportagem na Nature, 2021](https://www.nature.com/articles/d41586-021-01429-6): lida. O osso de Border Cave, com 29 riscos feitos com quatro instrumentos, e como se tenta separar registro de enfeite.
  - [Francesco d'Errico e outros, "From number sense to number symbols", 2018](https://eld.bl.uk/catalog/100056305845_0x000001): lida em parte (só o resumo). O osso de Border Cave tem de 42 a 44 mil anos.
  - [Oisín Parkinson-Coombs e outros, "Was the Ishango Bone (...) a Mathematical Tool?", 2026](https://escholarship.org/uc/item/5sk7g51r): lida, no PDF que o autor baixou. O teste com réplicas do osso: 48 estudantes acertaram de 30% a 63% das vezes nas três tarefas exatas, e o dobro do tamanho ajudou na contagem de um lado inteiro.
  - [Vladimir Pletser e Dirk Huylebrouck, resposta a Keller, 2016](https://arxiv.org/pdf/1607.00860): lida em parte (a versão em inglês, pp. 16–28). As objeções de Keller, copiadas por quem ele critica.
  - [Dirk Huylebrouck, "Mathematical Carvings", em *Africa and Mathematics*, 2019](https://link.springer.com/chapter/10.1007/978-3-030-04037-6_8): lida em parte (o texto aberto). A conta do calendário de Marshack e os riscos que ele acrescentou.
  - [Museu de Ciências Naturais da Bélgica, página da exposição, sem autor nem data](https://www.naturalsciences.be/en/museum/exhibitions-activities/exhibitions/250-years-of-natural-sciences/the-ishango-bone): lida. O achado em 1950, na margem congolesa do lago Eduardo.
  - [Fred Espenak, "Eclipses and the Moon's Orbit", NASA](https://eclipse.gsfc.nasa.gov/SEhelp/moonorbit.html): lida em parte (a duração do mês lunar). Os 29 dias e meio de uma lua nova à seguinte.
  - [Eric W. Weisstein, verbete "Lebombo Bone", MathWorld](https://mathworld.wolfram.com/LebomboBone.html): lida. Só para dizer que o osso de Lebombo é o de Border Cave.
  - Olivier Keller, "The fables of Ishango", 2010: não li (acesso barrado). Seria a crítica à leitura numérica na voz do crítico.
- **Exemplo ou figura:** os mesmos riscos lidos como jogo com números, como base 12 e como calendário lunar, e o que cada leitura consegue provar. Figura: as três colunas de riscos do osso, com a quantidade de cada grupo no relatório de 1957 (11, 13, 17 e 19; 3, 6, 4, 8, 10, 5, 5 e 7; 11, 21, 19 e 9) e a marca de dúvida em dois grupos do meio, o 10 e o primeiro 5.
- **Matemática:** não tem; só há contagem simples.

#### Capítulo: Contar em grupos

- **Objetivo:** explicar a ideia de base pelos grupos de dez, de vinte e de sessenta, com o binário só citado.
- **Fontes:**
  - [Bernard Comrie, "Numeral Bases", World Atlas of Language Structures, 2013](https://wals.info/chapter/131): lida. Numa amostra de 196 línguas, 125 contam por dez, 22 misturam vinte e cem e 20 contam só por vinte.
  - [Stephen Chrisomalis, *Numerical Notation: A Comparative History*](https://assets.cambridge.org/97805218/78180/excerpt/9780521878180_excerpt.pdf): lida em parte (pp. 1–10). A definição de base pelas potências e a base 10 como comum, mas não universal.
  - [Roland B. Dixon e A. L. Kroeber, "Numeral Systems of the Languages of California", 1907](https://archive.org/stream/jstor-659483/659483_djvu.txt): lida em parte (pp. 663, 665–669 e 684–685). Um dialeto do yuki, com palavras tiradas dos dedos, contava de quatro em quatro: ter dez dedos não obriga à base 10.
  - [Mathieu Avanzi e André Thibault, sobre o sistema vigesimal em francês, 2019](https://hal.sorbonne-universite.fr/hal-02531919v1/document): lida em parte (resumo, pp. 1–4 e 14–16). O "quatre-vingts" como vestígio da contagem por vinte, de origem sem conclusão firme.
  - [Michael A. Lombardi, sobre a divisão da hora em 60 minutos, 2007](https://www.scientificamerican.com/article/experts-time-division-days-hours-minutes/): lida. O 60 no ângulo e na hora, os seis primeiros divisores e o fato de não se saber por que 60 foi escolhido. A data que dá para a base 60 não se usa.
  - [Jöran Friberg, "Three thousand years of sexagesimal numbers in Mesopotamian mathematical texts", 2019](https://link.springer.com/article/10.1007/s00407-019-00221-3): lida em parte (resumo e começo da conclusão). A contagem por sessenta já no fim do quarto milênio a.C., alternando grupos de 10 e de 6.
  - [Jens Høyrup, "As the Outsider Walked In", 2010](https://rucforsk.ruc.dk/ws/files/31560363/Hoyrup_2010_c_As_the_Outside_Walked_In_preprint.pdf): lida em parte (resumo, pp. 2, 12 e 19–22). Segundo ele, Thureau-Dangin mostrou em 1932 que o 60 não partiu dos pesos e medidas.
  - [Mike Barrus e W. Edwin Clark, *Elementary Number Theory*, seção 1.5](https://math.libretexts.org/Bookshelves/Combinatorics_and_Discrete_Mathematics/Elementary_Number_Theory_(Barrus_and_Clark)/01%3A_Chapters/1.05%3A_The_Division_Algorithm): lida em parte (enunciado e prova). A divisão com resto, só para comparar: a licença proíbe o uso comercial.
  - [Bernard Comrie, "Typology of Numeral Systems", documento sem data](https://lingweb.eva.mpg.de/channumerals/TypNumCuhk_11ho.pdf): lida. O *quatre-vingt-douze* como quatro vezes vinte mais doze, e os espaços entre os dedos ligados ao oito em línguas da Califórnia que ele não nomeia.
  - [Harald Hammarström, "Numerals in the World's Languages", slides de palestra, 2008](https://lingvistkredsen.ku.dk/pdf/Oplaeg_Hammerstroem_08.pdf): lida. As palavras para mão, pé e homem em sistemas de cinco, dez e vinte no mundo todo. As porcentagens são estimativa do autor e não se usam.
  - [Fridtjof Nansen, *Eskimo Life*, capítulo 12, tradução de 1893](https://en.wikisource.org/wiki/Eskimo_Life/Chapter_12): lida em parte (o trecho sobre os numerais). Na Groenlândia, o vinte dito como um homem inteiro. A linguagem da época não se repete.
  - [Andrea Bender e Sieghard Beller, "Fingers as a Tool for Counting", 2011](https://www.frontiersin.org/articles/10.3389/fpsyg.2011.00256/full): lida em parte (o trecho sobre o tamanho da base). Contar os espaços entre os dedos leva à base 4.
  - [Académie française, "Septante, octante, nonante", sem autor nem data](https://dictionnaire-academie.fr/article/QDL078): lida em parte. A contagem de vinte em vinte na França medieval. A origem que ela dá como possível não se usa.
  - [Prefeitura de Paris, sobre os hospitais da cidade, sem autor, atualizada em abril de 2020](https://www.paris.fr/pages/grandes-et-petites-histoires-sur-les-hopitaux-parisiens-7694): lida em parte (o item sobre os Quinze-Vingts). O nome que diz quinze vezes vinte membros, para um exercício.
  - [Marvin A. Powell, "The Origin of the Sexagesimal System", 1972](https://journals.uc.edu/index.php/vl/article/view/5115): lida em parte (pp. 5–15 e 18). A explicação de Téon de Alexandria pelos divisores e a de Neugebauer pelos pesos e medidas, com a crítica.
  - [Florian Cajori, *A History of Mathematics*, 1919](https://en.wikisource.org/wiki/A_History_of_Mathematics_(1919)/The_Babylonians): lida em parte (os trechos sobre a base 60). A mistura das bases 6 e 10, já registrada como palpite, e a divisão da hora atribuída aos babilônios.
- **Exemplo ou figura:** 47 ovelhas são 4 grupos de dez e sobram 7, ou 2 grupos de vinte e sobram 7; 75 minutos são 1 grupo de sessenta e sobram 15. O capítulo abre com as 92 varetas do feixe do Estreito de Torres, em maços de dez e, como no francês, de vinte. Figuras: os mesmos 47 pontos em grupos de dez e em grupos de vinte; e uma caixa com dez maços de dez varetas, para a potência.
- **Matemática:** demonstra que, ao juntar em grupos do mesmo tamanho até não dar mais, o resto é sempre menor que o grupo e o resultado é um só. O capítulo "De uma base para outra" se apoia nela.

| Conceito | Imagem (tipo) | O que o leitor precisa saber antes |
| --- | --- | --- |
| Base | figura geométrica: os mesmos pontos em grupos de tamanhos diferentes | multiplicação |
| Resto do agrupamento | figura geométrica: a mesma do conceito anterior, com o resto em destaque | divisão com resto |
| Potência | árvore: grupo de grupos, dez grupos de dez são cem | multiplicação |

### Parte: Escrever o número

#### Capítulo: Da argila à escrita

- **Objetivo:** contar como o registro de quantidades virou número escrito na Mesopotâmia, e o que ainda se discute.
- **Fontes:**
  - [Christopher Woods (org.), *Visible Language*, 2010, capítulo 2](https://oi-idb-static.uchicago.edu/multimedia/81/OIMP%2032%20-%20Woods,%20Chris%20-%20Visible%20Language.pdf): lida em parte (pp. 33–50, 60–65 e 69). As tabuletas de Uruk, o sistema que muda com a coisa contada, os envelopes e a tese das fichas com a crítica.
  - [Robert K. Englund, "The state of decipherment of proto-Elamite", 2004](https://cdli.earth/files-up/publications/englund2004c.pdf): lida em parte (pp. 100, 118–123 e 127). As datas da figura, que ele chama de provisórias.
  - [Jacob L. Dahl, sobre o começo da escrita cuneiforme, 2025](https://ora.ox.ac.uk/objects/uuid:4e617379-45da-444b-a9aa-1ca2d01f10bf/files/s9s161833v): lida em parte (pp. 286–297). Os três passos, que podem ter se sobreposto, e quem os contesta.
  - [Denise Schmandt-Besserat, "Tokens: Facts and Interpretation", 1986](https://sites.utexas.edu/dsb/wp-content/uploads/sites/3043/2021/10/New-Tokens-FactsandInterpretationVisibleLanguage.pdf): lida (menos algumas notas). A tese das fichas, na voz da autora.
  - [Paul Zimansky, resenha de *Before Writing*, 1993](https://urkesh.org/attach/Zimansky1993.pdf): lida. A crítica à ideia de que as fichas complexas viraram palavras.
  - [Peter Damerow, "The Origins of Writing and Arithmetic", 2012](https://www.mprl-series.mpg.de/media/studies/1/10/Studies1ch6.pdf): lida em parte (pp. 158–163, 166 e 167). A passagem lenta ao número abstrato.
  - [Jens Høyrup, "What Is a Number?", 2019](https://www.mprl-series.mpg.de/media/proceedings/11/3/Proceedings11Chap03.pdf): lida. A posição contrária: o número abstrato já estava em Uruk.
  - [Robert K. Englund, "Proto-Cuneiform Account-Books and Journals", 2004](https://cdli.earth/files-up/publications/englund2004a.pdf): lida em parte (pp. 23–35). A marca redonda que vale 10 potes, cerca de 150 litros de cevada ou cerca de 6 hectares.
  - [Robert K. Englund, "An Examination of the 'Textual' Witnesses to Late Uruk World Systems", 2006](https://cdli.earth/files-up/publications/englund2006a.pdf): lida em parte (pp. 14–28). As fichas simples como precursoras dos sinais de número, a recusa das complexas e quantos envelopes se conhecem.
  - [Kathryn Kelley e outros, "Seals and signs", 2024](https://www.cambridge.org/core/product/B3C2D400F3F80A7A0162D9035C9C2804/core-reader): lida em parte (introdução e os trechos sobre fichas e selos). A data das tabuletas de Uruk e a ligação entre ficha e sinal, que raramente se demonstra fora dos números.
  - [Lucy E. Bennison-Chapman, "Reconsidering 'Tokens'", 2019](https://www.cambridge.org/core/journals/cambridge-archaeological-journal/article/abs/reconsidering-tokens-the-neolithic-origins-of-accounting-or-multifunctional-utilitarian-tools/7E6C04CB040AD8AA0EA84B94D4D275C4): lida em parte (só o resumo). O começo das fichas e os vários usos delas no Neolítico.
  - [Jürgen Renn, "Learning from Kushim About the Origins of Writing and Farming", 2019](https://www.mprl-series.mpg.de/media/proceedings/11/2/Proceedings11Chap02.pdf): lida em parte (pp. 12–18). A tabuleta de Kushim, com cinco sistemas, e a data de 2600 a.C. para os números abstratos.
  - [Karenleigh A. Overmann, "Updating the Abstract-Concrete Distinction in Ancient Near Eastern Numbers", 2018](https://cdli.earth/articles/cdlj/2018-1): lida em parte (resumo e trechos). O número abstrato desde o começo.
  - [Registro do ovo de Nuzi, HSS 16, 449, na CDLI](https://cdli.earth/artifacts/409396): lida. O período de 1400 a 1100 a.C.
  - [Andrew Dalby, "Rosetta Stone", 2019](https://en.wikiversity.org/wiki/WikiJournal_of_Humanities/Rosetta_Stone): lida em parte (os trechos sobre a decifração). O que é a Pedra de Roseta.
  - [A. Leo Oppenheim, "On an Operational Device in Mesopotamian Bureaucracy", 1959](https://urkesh.org/attach/Oppenheim1958.pdf): lida. O envelope de Nuzi, com 48 pedrinhas pela nota do achado, e a tabuleta irmã, que traz 49.
  - Tzvi Abusch, "Notes on a Pair of Matching Texts", 1981: não li (livro impresso). Decidiria entre 48 e 49 pedrinhas em Nuzi.
- **Exemplo ou figura:** as fichas guardadas num envelope de argila, com as marcas delas por fora. O envelope de Nuzi entra como história curiosa. Figura: a sequência ficha, envelope marcado e tabuleta, com a legenda de que as datas são aproximadas e as três podem ter convivido.
- **Matemática:** não tem.

#### Capítulo: Os sinais que se somam

- **Objetivo:** ler e escrever números egípcios e romanos, e ver por que muitos números ficam longos.
- **Fontes:**
  - [Stephen Chrisomalis, *The Comparative History of Numerical Notation*, tese de 2003](https://mcgill.scholaris.ca/server/api/core/bitstreams/d8424170-5f55-4ec4-ad11-f4621b0c5c78/content): lida em parte (entre elas, as pp. 81–105, 154–182 e 199). A escrita hieroglífica, a hierática e a romana; 999 em 27 sinais hieroglíficos e em 3 hieráticos. As médias de comprimento não se usam.
  - [James Henry Breasted, *Ancient Records of Egypt*, v. II, 1906](https://archive.org/download/ancient-records-of-egypt-vol-2_202011/Ancient%20Records%20Of%20Egypt%20Vol-2.pdf): lida em parte (pp. 163–164, 193–195 e 198–200). O 276 e o 4622 nos Anais de Tutmés III, em Karnak.
  - [Kurt Sethe, *Von Zahlen und Zahlworten bei den alten Ägyptern*, 1916](https://archive.org/stream/vonzahlenundzahl00seth/vonzahlenundzahl00seth_djvu.txt): lida em parte (índice, pp. 1–4 e trechos até a 14). O que cada sinal egípcio desenha, com a dúvida nos de 1 e de 10.
  - [Annette Imhausen, "Calculation", UCLA Encyclopedia of Egyptology, 2026](https://journalpub.escholarship.org/nelc_uee/article/3928/galley/48753/download): lida em parte (pp. 1–7). Os sistemas de números do Egito antigo.
  - [J. J. O'Connor e E. F. Robertson, "Egyptian numerals", 2000](https://mathshistory.st-andrews.ac.uk/HistTopics/Egyptian_numerals/): lida. O redesenho dos sinais de 276 e de 4622, que serviu para conferir a quantidade de sinais da figura.
  - [James C. Egbert, *Introduction to the Study of Latin Inscriptions*, 1896](https://distantreader.org/stacks/trust/uc2/uc2_ark+=13960=t3513wr9m.txt): lida em parte (pp. 72–75). As formas romanas nas inscrições e a raridade do IX.
  - [Epitáfio de Gaius Valerius, RIB 257, em Lincoln](https://romaninscriptionsofbritain.org/inscriptions/257): lida. IX e XIIII na mesma pedra.
  - [Florian Cajori, *A History of Mathematical Notations*, v. I, 1928](https://en.wikisource.org/wiki/A_History_Of_Mathematical_Notations/Volume_1/Romans): lida em parte (§§ 46–58). As hipóteses sobre a origem dos sinais romanos.
  - [Theodor Mommsen, *The History of Rome*, livro I, capítulo 14, tradução inglesa sem data na página](https://en.wikisource.org/wiki/The_History_of_Rome_(Mommsen)/Book_1/Chapter_14): lida em parte (os trechos sobre os sinais). As hipóteses das mãos e das letras gregas, na voz do autor, e o sinal de 50 que os etruscos teriam tomado dos romanos.
  - [Epitáfio de Gaius Saufeius, RIB 255, em Lincoln](https://romaninscriptionsofbritain.org/inscriptions/255), e [inscrição de Trajano, RIB 665, em York](https://romaninscriptionsofbritain.org/inscriptions/665): lidas. VIIII numa lápide da parte mais tardia do século I e numa inscrição oficial de 107 ou 108.
  - [Gordon J. Laing, "Roman Milestones and the Capita Viarum", 1908](https://penelope.uchicago.edu/Thayer/E/Journals/TAPA/39/Milestones_and_the_Capita_Viarum*.html): lida em parte. Os marcos com CCLXIIX, que ele data de 187 a.C., e a dúvida de Mommsen.
  - [Filippo Canali De Rossi, "Due note di epigrafia tardo-repubblicana", sem data na parte aberta](https://publicacions.iec.cat/repository/pdf/00000368%5C00000036.pdf): lida em parte (pp. 231–235). O 84 como XXCIIII na pedra de Polla e a data em disputa.
  - [Annette Imhausen, "Some uses and associations of mathematics", 2022](https://ems.press/content/book-chapter-files/33357?nt=1): lida em parte (seções 1 e 2). A maça de Narmer por volta de 3000 a.C. e as cerca de 100 etiquetas com incisões da tumba U-j.
  - [Instituto de Arte e Arqueologia Egípcias da Universidade de Memphis, "Timeline of Ancient Egypt"](https://www.memphis.edu/egypt/resources/timeline.php): lida. As datas das épocas do Egito antigo.
  - [National Geographic Society, "Rome's Transition from Republic to Empire", 2025](https://education.nationalgeographic.org/resource/romes-transition-republic-empire/): lida. O começo da República romana, em 509 a.C., o do Império, em 27 a.C., e Augusto como primeiro imperador.
  - [Instituto de Arte e Arqueologia Egípcias da Universidade de Memphis, "Pre-Dynastic Macehead"](https://www.memphis.edu/egypt/exhibit/macehead.php): lida. O que era uma maça.
  - [Projeto Noto, Noto Sans Egyptian Hieroglyphs](https://github.com/notofonts/egyptian-hieroglyphs): consultada. O contorno do lótus, do dedo, do girino e do deus na figura dos sete sinais, na versão 2.000, que vem com o macOS, e a licença aberta.
  - [Héctor Horacio Gerván, "Beyond the Mathematical Papyri", 2025](https://rosetta.bham.ac.uk/wp-content/uploads/Gervan_Beyond-the-Mathematical-Papyri_Rosetta30.pdf): lida em parte (pp. 28 e 31–36). A escrita por multiplicação na hieroglífica desde o Novo Império.
  - [Paul Keyser, "The Origin of the Latin Numerals 1 to 1000", 1988](https://www.journals.uchicago.edu/doi/10.2307/505248): não li (acesso recusado). É em quem se apoiam os que defendem a origem em entalhes.
- **Exemplo ou figura:** 276, a contagem de gado nos Anais de Tutmés III, em Karnak (104 bois e 172 bezerros e vacas), pede 15 sinais em hieróglifos (2 centenas, 7 dezenas e 6 unidades) e 7 em romano (CCLXXVI); 999 e 1000 lado a lado; a lápide RIB 257, com IX e XIIII. Figuras: a dos sete sinais hieroglíficos, com o valor de cada um, dita como redesenho; e a do 276 nesses sinais, dita como redesenho, e não como cópia da pedra.
- **Matemática:** demonstra que, na escrita hieroglífica comum e até 999 999, um número gasta tantos sinais quanto a soma dos nossos algarismos; por isso 999 pede 27. Na hierática, a do papiro, 999 cabe em 3.

| Conceito | Imagem (tipo) | O que o leitor precisa saber antes |
| --- | --- | --- |
| Sistema aditivo | figura geométrica: os sinais de 276 separados por valor | adição e a base 10 |
| Quantidade de sinais de um número | figura geométrica: a mesma do conceito anterior, com a contagem de cada grupo | sistema aditivo |

#### Capítulo: A posição muda o valor

- **Objetivo:** ler e escrever números babilônicos, na base 60, e ver a dúvida que a casa vazia cria.
- **Fontes:**
  - [Xiaoli Ouyang e Christine Proust, "Place-Value Notations in the Ur III Period", 2022](https://link.springer.com/10.1007/978-3-030-98361-1_5): lida em parte (entre elas, a seção 5.1). As provas mais antigas, de Ur III (cerca de 2112 a 2004 a.C.), a data em debate e o sistema aditivo para animais e dias de trabalho.
  - [Christine Proust, "Floating calculation in Mesopotamia", 2016](https://cdli.mpiwg-berlin.mpg.de/articles/cdlp/5.0.pdf): lida em parte (pp. 1–8, 10 e 22–24). Os dois sinais, a soma dentro da casa e a casa que vale 60 vezes a da direita.
  - [Ficha e foto da tabuleta NBC 7344, na CDLI](https://cdli.earth/artifacts/254767): lida. A tabuada do 5, da Coleção Babilônica de Yale, de um período que vai de cerca de 1900 a 1600 a.C., com foto de licença livre.
  - [Ficha e fotos da NBC 7344 no Museu Peabody de Yale](https://peabody.collections.yale.edu/view/object/e0a3c5d7-989e-4e14-94a6-53338343c5cf): lida. As fotos em que a linha do 15 se lê como 1 e 15, e o lugar do resultado do 12, quebrado.
  - [Tabuadas e recíprocos babilônicos, página da Universidade de Stony Brook, sem autor nem data](https://www.math.stonybrook.edu/~tony/whatsnew/may12/tablets/bab-mult2.html): lida. A transcrição de parte da NBC 7344, com 1 na linha do 12 e o 19 como 20 menos 1.
  - [Ficha e transcrição da tabuleta MMA 57.16.02, na CDLI](https://cdli.earth/artifacts/273569): lida. Outra tabuada do 5, do Metropolitan Museum, com 1 e 15 na linha do 15.
  - [Peter Damerow, "The Impact of Notation Systems", 2016](https://mprl-series.mpg.de/studies/8/4/index.html): lida em parte (seção 3.6). A invenção posta em Ur III, com provas muito escassas.
  - [Alexander Jones, "Numbers on Clay", 2010](https://isaw.nyu.edu/exhibitions/before-pythagoras/pamphlet.pdf): lida (o texto). As dezenas à esquerda das unidades e os sinais de 1 a 50.
  - [Duncan J. Melville, "Cuneiform numbers", 2003](https://myslu.stlawu.edu/~dmel/mesomath/Numbers.html): lida (o texto). A cunha vertical para 1 e a de canto para 10.
  - [Dirk Schlimm e Katherine Skosnik, "Symbols for nothing", 2010](https://www.cs.mcgill.ca/~dirk/schlimm_skosnik_2010-CSHPM-symbolsfornothing.pdf): lida em parte (pp. 1 e 4–9). O espaço na casa vazia, a dúvida que ele cria e o sinal separador da era selêucida. Não se usa para a forma dos sinais.
  - [Stephen Chrisomalis, *The Comparative History of Numerical Notation*, tese de 2003](https://mcgill.scholaris.ca/server/api/core/bitstreams/d8424170-5f55-4ec4-ad11-f4621b0c5c78/content): lida em parte (pp. 362–376 e, sobre os maias, 427–436). O babilônico como o primeiro sistema posicional, a forma dos sinais, a casa vazia e onde esses números eram usados.
  - [Jens Høyrup, *Algebra in Cuneiform*, introdução, 2017](https://mprl-series.mpg.de/textbooks/2/2/index.html): lida em parte (o contexto histórico e o quadro da p. 14). A escrita por posição servia às contas intermediárias.
- **Exemplo ou figura:** a tabuada do 5 da tabuleta NBC 7344, de Yale, em que 12 × 5 = 60 é uma cunha só, igual ao 1, e 15 × 5 = 75 é 1:15, ou seja, 1 × 60 + 15; o mesmo sinal pode valer 1 ou 60, e só o contexto diz qual. Figuras: os sinais de 1 a 9 e de 10 a 50; o 75 nos sinais babilônicos, com o valor de cada casa; o 75 antes e depois de passar uma casa; e duas cunhas verticais lidas como 2, 61 e 3601, conforme o espaço.
- **Matemática:** demonstra que passar uma casa para a esquerda multiplica o número por 60.

| Conceito | Imagem (tipo) | O que o leitor precisa saber antes |
| --- | --- | --- |
| Valor da posição | figura geométrica: as casas lado a lado, com o valor de cada uma | base e potência |
| Passar uma casa | algoritmo passo a passo: o mesmo número antes e depois de passar | valor da posição |

#### Capítulo: Quantos de cada

- **Objetivo:** ler os números chineses, que dizem quantas centenas, dezenas e unidades há.
- **Fontes:**
  - [Ficha do casco R041288, no museu da Academia Sinica](https://museum.sinica.edu.tw/en/collection/7/item/776/): lida. A caçada com 164 raposas e 159 filhotes de cervo, do reinado de Wu Ding, com a transcrição do museu.
  - [Stephen Chrisomalis, *The Comparative History of Numerical Notation*, tese de 2003](https://mcgill.scholaris.ca/server/api/core/bitstreams/d8424170-5f55-4ec4-ad11-f4621b0c5c78/content): lida em parte (pp. 21–24, 52–54, 309–310, 384–418, 427–436, 527 e 555–564, com saltos). Os sinais dos ossos, a escrita clássica, as varetas e a definição de sistema multiplicativo.
  - [Rémi Anicotte, "Chinese Names for Integers", 2015, na cópia de 2018](https://arxiv.org/pdf/1810.11233v1.pdf): lida. O 1 089 e o 210 de um manuscrito do século II a.C., a regra do sinal de 1 e a palavra posta no vão no chinês moderno.
  - [Adam C. Schwartz, "Shang Sacrificial Animals"](https://doi.org/10.1017/9781108551571.003): lida em parte (p. 20 e um trecho da p. 28). A data do rei Wu Ding e do fim da dinastia Shang.
  - [William G. Boltz, sobre a origem da escrita chinesa, 2019](https://mprl-series.mpg.de/proceedings/11/5/index.html): lida em parte (o trecho sobre os ossos). Os ossos oraculares e a data deles.
  - [Alexei Volkov, "Chinese Counting Rods", 2018](https://link.springer.com/chapter/10.1007/978-3-319-73396-8_7): lida em parte (resumo, introdução, história e representação dos números). As varetas, com a data discutida.
  - [Karine Chemla, "Histories of Numbers", 2021](https://www.gresham.ac.uk/sites/default/files/transcript/2021-10-20-1600_CHEMLA_BSHM-T.pdf): lida. Os caracteres no texto e as varetas na conta.
  - [Juliana Vignado, sobre os numerais do português, 2020](https://cadernos.abralin.org/index.php/cadernos/article/download/159/171): lida em parte (resumo e pp. 3, 5, 6 e 10). A mesma ideia na fala, como em "duas mil pessoas".
  - Redouane Djamouri, "L'emploi des signes numériques dans les inscriptions Shang", 1994: não li (o site recusou o acesso automático). Traria os sinais de 70 e 90 dos ossos.
- **Exemplo ou figura:** o caso real é o casco de tartaruga R041288, de cerca de 1200 a.C., com 164 raposas de uma caçada escritas em três sinais: cem, sessenta e quatro. Na escrita clássica, 276 tem 5 sinais, 二百七十六: dois, cem, sete, dez, seis. Figuras: os três sinais do 164; os treze sinais clássicos; os cinco sinais do 276, cada quantidade ligada ao seu "de quê"; e três números para ler, no exercício. No texto, os sinais aparecem pelo nome do valor, sem caracteres chineses.
- **Matemática:** só com exemplo: 276 = 2 × 100 + 7 × 10 + 6.

| Conceito | Imagem (tipo) | O que o leitor precisa saber antes |
| --- | --- | --- |
| Sistema multiplicativo | árvore: 276 aberto em 2 centenas, 7 dezenas e 6 unidades | multiplicação e a base 10 |

#### Capítulo: O vinte dos maias

- **Objetivo:** ler e escrever quantidades de dias como os maias, com pontos, barras e casas, e dizer o que se discute sobre a posição.
- **Fontes:**
  - [Stephen Chrisomalis, *The Comparative History of Numerical Notation*, tese de 2003](https://mcgill.scholaris.ca/server/api/core/bitstreams/d8424170-5f55-4ec4-ad11-f4621b0c5c78/content): lida em parte (pp. 52, 298 e 419–453). Os sinais, quem os usava antes dos maias, as colunas que só contam tempo, a leitura que nega a posição, a invenção independente na Mesoamérica e o trecho de Diego de Landa sobre o cacau, em inglês, na edição de Tozzer, de 1941.
  - [Fotos do Códice de Dresden, no Wikimedia Commons](https://commons.wikimedia.org/wiki/File:The_Dresden_Codex_WDL11621.pdf): lidas em parte (pp. 46, 49, 50, 72 e 73 do códice). Os números das figuras e do texto, vistos no original: 236, 90, 250 e 8; 326, 576 e 584; 390, escrito 19 e 10; 130, 260 e 455.
  - [Ernst Förstemann, comentário do Códice de Dresden, 1906](https://www.gutenberg.org/ebooks/43519): lida em parte (pp. 24, 46–58 e 71–73 do códice). Os dias de Vênus, os totais e a série de 65 em 65.
  - [David Stuart, "The Misunderstanding of Maya Math", 2012](https://mayadecipherment.com/2012/05/02/the-misunderstanding-of-maya-math/): lida, com os comentários. A base 20 pura por posição, que ele não conhece em nenhum documento, e a ressalva de Nick Hopkins.
  - [Sylvanus Griswold Morley, *An Introduction to the Study of the Maya Hieroglyphs*, 1915](https://www.gutenberg.org/ebooks/43491): lida em parte (pp. 37–134, por trechos). A comparação com a nossa escrita, a terceira casa, o autor maia do século XVIII e o 390 escrito 19 e 10, notado por Bowditch em 1910 (nota 78).
  - [George E. Stuart, "The Beginning of Maya Hieroglyphic Study", 1989](https://www.mesoweb.com/bearc/cmr/RRAMW29.pdf): lida em parte (pp. 15, 16, 18 e 21). As cartas de Rafinesque sobre os pontos e as barras e McCulloh, que já dizia maia o códice em 1829.
  - [Robert Cahn e Marcus Winter, "The San José Mogote Danzante", 1993](https://journals.iai.spk-berlin.de/index.php/indiana/article/download/1813/1451): lida em parte. A data contestada da pedra que seria a mais antiga.
  - [David e Alejandra Bolles, gramática do iucateque, seção dos números](https://www.famsi.org/research/bolles/grammar/section11.htm): lida (a seção). Os nomes de 20, 400 e 8 000 e os exemplos do 28 e do 384.
  - [Gerardo Aldana, "Maya Calendar and Mesoamerican Astronomy"](https://ethos.lps.library.cmu.edu/article/id/520): lida em parte (introdução e a seção sobre o códice). A licença proíbe uso comercial: só para conferir, e não entra no capítulo.
- **Exemplo ou figura:** o caso real é a tabela de Vênus do Códice de Dresden: 236 dias, escritos 11 sobre 16, e a soma 326 + 250 = 576, escrita 1, 10 e 16, que mostra a terceira casa de 360. O 47 e o 276 viram dias, e o texto diz que são exemplos do livro. Figuras: as quatro colunas da página 50; 47 e 276 em casas empilhadas; a soma com a terceira casa; e três colunas para ler, no exercício.
- **Matemática:** só com exemplo: os sinais de uma casa vão até 19, com barras de cinco e pontos de um; a segunda casa vai, em regra, até 17, e duas casas chegam a 359. A coluna maia tem uma definição em bloco, sem demonstração.

| Conceito | Imagem (tipo) | O que o leitor precisa saber antes |
| --- | --- | --- |
| Coluna maia | figura geométrica: as casas empilhadas, com o valor de cada uma | valor da posição |

### Parte: Dez sinais bastam

#### Capítulo: De uma base para outra

- **Objetivo:** passar um número de base e demonstrar que, em cada base, ele se escreve de um só jeito.
- **Fontes:**
  - [Wissam Raji, *Elementary Number Theory*, seção 1.4](https://math.libretexts.org/Bookshelves/Combinatorics_and_Discrete_Mathematics/Elementary_Number_Theory_(Raji)/01%3A_Introduction/1.04%3A_Representations_of_Integers_in_Different_Bases): lida (a seção). A prova para comparar, com licença que permite uso comercial. Três descuidos dela não entram no livro: excluir os números de uma casa só; não dizer, na unicidade, que a casa comparada é a primeira diferente a contar da direita; e chamar de positivos quocientes que terminam em 0.
  - [Charles Staats III, "Positional Notation for Natural Numbers in an Arbitrary Base", 2023](https://www.isa-afp.org/entries/DigitsInBase.html): lida em parte (os enunciados). As hipóteses completas do enunciado.
  - [Donald E. Knuth, *The Art of Computer Programming*, v. 2, seção 4.1](https://www.informit.com/articles/article.aspx?p=2221791): lida (o trecho aberto). A história das bases em geral, com Pascal e Caramuel.
  - [Blaise Pascal, "De numeris multiplicibus", na edição de 1923](https://archive.org/details/uvresdeblaisepas03pasc): lida em parte (pp. 311–322 e 329–338, com a introdução dos editores). A base 10 como escolha, e não necessidade, e a data do escrito.
  - [Juan Caramuel, *Mathesis biceps*, 1670](https://archive.org/details/bub_gb_kXI6KqucqyoC): lida em parte (o índice da "Arithmetica", as pp. XLIV–XLV, 93 e 94 e trechos). As contas em outras bases.
  - [Georg Cantor, "Ueber die einfachen Zahlensysteme", 1869](https://archive.org/details/zeitschriftfurma1418unse): lida em parte (§§ 1 a 3 e a última página). Um resultado mais geral, que inclui o do capítulo.
  - [Grégory Chambon, "Notations de nombres et pratiques de calcul en Mésopotamie", 2012](https://www.numdam.org/item/10.24033/rhm.166.pdf): lida em parte (pp. 5–32). O engano de base na tabuleta M. 8613, de Mari.
  - [Christine Proust, "Numération centésimale de position à Mari", 2002](https://sepoa.fr/wp/wp-content/uploads/2021/06/fm-6-entier.pdf): lida (o artigo). A tabuleta M. 7857, que põe a base 60 ao lado da escrita decimal.
  - [Ficha da tabuleta M. 7857 na Cuneiform Digital Library Initiative](https://cdli.earth/artifacts/368220): lida. A data da tabuleta.
  - Anton Glaser, *History of Binary and Other Nondecimal Numeration*, 1981: não li (livro impresso). Poderia dizer quem primeiro provou o resultado.
- **Exemplo ou figura:** 4 000 na base 60 vira 1:6:40, porque 1 × 3 600 + 6 × 60 + 40 = 4 000; o texto faz também o caminho de volta. O caso real é o da tabuleta M. 8613, de Mari: o escriba leu 13:48, que são 828, como 1348. Figura: a conta passo a passo, dividindo por 60 até o quociente ser 0 (66 e resto 40; 1 e resto 6; 0 e resto 1), com os restos lidos do último para o primeiro.
- **Matemática:** demonstra que as divisões sucessivas acabam e que os restos formam a escrita do número; e que, em cada base a partir de 2, todo número de 1 em diante tem uma escrita com o primeiro algarismo diferente de 0, e só uma; o zero se escreve 0 por convenção. Apoia-se na demonstração do capítulo "Contar em grupos".

| Conceito | Imagem (tipo) | O que o leitor precisa saber antes |
| --- | --- | --- |
| Divisões sucessivas | algoritmo passo a passo: 4 000 dividido por 60, com o resto de cada passo | base, potência e valor da posição |
| Escrita única em cada base | sem imagem: a figura mostraria um número só, e a afirmação vale para todos | divisões sucessivas e a demonstração do capítulo "Contar em grupos" |

#### Capítulo: Os algarismos da Índia

- **Objetivo:** contar como nasceram os algarismos e a escrita por posição, com o zero só citado.
- **Fontes:**
  - [Stephen Chrisomalis, *The Comparative History of Numerical Notation*, tese de 2003](https://mcgill.scholaris.ca/server/api/core/bitstreams/d8424170-5f55-4ec4-ad11-f4621b0c5c78/content): lida em parte (pp. 257, 286–308, 319–320, 326–327 e 392–394). Os sinais brami, a origem não resolvida, a data da posição e a crítica às influências de fora.
  - [E. Hultzsch, *Inscriptions of Asoka*, 1925](https://archive.org/stream/InscriptionsOfAsoka.NewEditionByE.Hultzsch/HultzschCorpusAsokaSearchable_djvu.txt): lida em parte (pp. 168–171 e o quadro final). O 256 dos editos, em três sinais: 200, 50 e 6.
  - [Georg Bühler, edição da inscrição de Pehowa](https://jainqq.org/pagetext/Epigraphia_Indica_Vol_01/032555/211): lida em parte (pp. 184–188), em cópia de terceiros. O ano 276, por extenso e em algarismos, em 882 ou 883 d.C.
  - [Kunthea Chhom, edição da inscrição K. 127](https://dharmalekha.info/texts/INSCIK00127): lida. A pedra do Camboja, com o ano 604 da era Saka, e não 605.
  - [Dominique Soutif, tese de 2009](https://theses.hal.science/tel-01355425/document): lida em parte (pp. 17–24). O 604 como 682 ou 683 d.C., no Camboja e em Sumatra, e como os riscos viraram o 2 e o 3.
  - [Bibhutibhusan Datta e Avadhesh Narayan Singh, *History of Hindu Mathematics*, 1935](https://archive.org/stream/in.ernet.dli.2015.56945/2015.56945.History-Of-Hindu-Mathematics-A-Source-Book-Part-1-numeral-Notation-And-Arithmetic_djvu.txt): lida em parte (pp. 25–60, 95–96, 118 e 120, com saltos). O 276 de Pehowa, a defesa da placa de 346 e a tabela das formas.
  - [David Eugene Smith e Louis Charles Karpinski, *The Hindu-Arabic Numerals*, 1911](https://www.gutenberg.org/cache/epub/22599/pg22599.txt): lida em parte (caps. II a IV). Os três sinais do 276 em brami e a origem do 2 e do 3.
  - [Edição das placas de Mankani, no *Corpus Inscriptionum Indicarum* IV](https://whatisindia.com/inscriptions/kalachuri-chedi/kalachuri-chedi-part1/miscellaneous2.html): lida, em cópia de terceiros. O editor julga falsa a placa de 346.
  - [Severo Sebokht, carta a Basílio de Chipre, 661 ou 662, tradução de 2022](https://www.roger-pearse.com/weblog/wp-content/uploads/2022/08/Severus-Sebokht-Letter-to-Basil-662-2022.pdf): lida. O elogio aos nove sinais, sem falar de casas nem de zero.
  - [Georg Bühler, *Indian Paleography*, em inglês, 1904](https://archive.org/details/in.gov.ignca.18230): lido em parte (§ 34 e começo do § 35A, pp. 97–103 da reimpressão de 1959). As regras dos números brami, a origem egípcia como hipótese e a placa de 346 como exemplo mais antigo.
  - [E. Hultzsch, edição das duas inscrições de Gwalior](https://jainqq.org/pagetext/Epigraphia_Indica_Vol_01/032555/177): lida em parte (pp. 160–162), em cópia de terceiros. O 270, o 187 e o 50, por extenso e em algarismos.
  - [Arlo Griffiths, edição da pedra de Palembang, N. 159](https://dharmalekha.info/texts/INSIDENK00159): lida. O ano 604 da era Saka.
  - [Arlo Griffiths, edição da pedra de Kota Kapur, N. 50](https://dharmalekha.info/texts/INSIDENK00050): lida. O ano 608 da era Saka, do exercício 3.
  - [Kim Plofker e outros quatro autores, resposta sobre o manuscrito de Bakhshali, 2017](https://journals.library.ualberta.ca/hssa/index.php/hssa/article/view/22): lida em parte (pp. 134–138, 142–143 e 145). Os textos indianos dos primeiros séculos d.C. que descrevem casas de base 10.
  - [Walter Eugene Clark, tradução do *Aryabhatiya*, 1930](https://en.wikisource.org/wiki/%C4%80ryabha%E1%B9%AD%C4%ABya_of_%C4%80ryabha%E1%B9%ADa): lida em parte (prefácio e a nota sobre a escrita de números com letras). A data de 499 e se Aryabhata escrevia em casas.
  - [Agathe Keller, comunicação sobre a escrita dos números na Índia, 2006](https://shs.hal.science/halshs-00150726): lida quase inteira. A regra das casas em Aryabhata e a hipótese de Filliozat.
  - Richard Salomon, *Indian Epigraphy*, 1998: não li (livro impresso). Decidiria sobre a placa de 346 e a primeira data com posição na Índia.
- **Exemplo ou figura:** 276 em brami, a escrita indiana antiga, em três sinais (200, 70 e 6), dito como montagem do livro; e o 276 real, com algarismos e posição, no ano da inscrição de Pehowa (882 ou 883 d.C.). A placa de Mankani, do ano 346, entra como data contestada. Figura: os riscos deitados que viraram o 2 e o 3. O livro termina com a frase de que a notícia dos algarismos seguia para o oeste.
- **Matemática:** só com exemplo: nove algarismos e um sinal para a casa vazia bastam para qualquer número, como o capítulo "De uma base para outra" já provou.

| Conceito | Imagem (tipo) | O que o leitor precisa saber antes |
| --- | --- | --- |
| Escrita por posição com nove algarismos | figura geométrica: 276 em sinais próprios e em casas | valor da posição e escrita única em cada base |

## Apêndices

O que vem depois do último capítulo, na entrega dos apêndices. Os arquivos ficam em `codigos-fontes/apendices/`, com os nomes que as conferências de texto procuram.

| Apêndice | Arquivo | O que traz |
| --- | --- | --- |
| Linha do tempo | `a-linha-do-tempo.qmd` | as principais datas do livro, cada uma com o capítulo que a conta |
| Glossário | `c-glossario.qmd` | os principais termos do livro, com a definição para o leitor |
| Fontes | `d-fontes.qmd` | os tipos de fonte, as mais citadas em cada capítulo, como conferir uma data e as principais perguntas abertas; a lista completa está em "Referências" |

## Decisões

O que foi decidido sobre título, ordem, recorte e termos, e o que foi descartado.

- **Título e subtítulo:** "A História da Contagem", com o subtítulo "Do osso de Ishango aos algarismos da Índia". Descartados: "A História da Contagem e dos Sistemas de Numeração", o nome com que o repositório nasceu, longo para a capa; e o subtítulo "Dos riscos no osso aos algarismos", que não diz onde a história termina.
- **Nome da terceira parte:** "Dez sinais bastam", escolhido pelo autor em 31/12/2026, porque conta também o sinal da casa vazia. Descartado: "Nove algarismos bastam", que deixava o zero de fora.
- **Recorte:** a história começa em contar sem números, com o osso de Ishango como primeiro caso, e termina na Índia, quando nove algarismos e um sinal para a casa vazia, com a posição, já bastam para escrever qualquer número, com o zero só citado. O fio é como escrever números cada vez maiores com poucos sinais. Descartado: um capítulo final sobre as bases em uso, que encostaria nos volumes do zero, da chegada à Europa e do binário; as que sobrevivem, como os 60 minutos da hora, aparecem como exemplo.
- **Páginas iniciais:** as mesmas quatro dos livros do C# e do .NET. O prefácio tem duas versões: a primeira na Estrutura inicial e a final com os Apêndices, porque ele só afirma o que está nos capítulos.
- **Termos:** algarismo, base, casa, correspondência um a um, número, resto, sinal, sistema aditivo, sistema de numeração, sistema multiplicativo, sistema posicional e valor da posição. A definição de cada um fica no [glossário](../glossario.md). O termo técnico da coluna "Evitar" pode aparecer uma vez, em itálico.
- **"Contar sem números", o que as fontes mudaram (29/12/2026):**
  - o objetivo dizia "sem nome nem sinal"; passou a "sem palavra própria nem sinal", porque quem conta pelo corpo usa o nome da parte do corpo;
  - o exemplo principal é o dos mundurucus, que usam a correspondência um a um por conta própria; os pirahãs entram como debate em aberto, porque os estudos discordam;
  - a cena do pastor continua inventada e ganha ao lado o caso real de Nuzi, dito como lembrança contada cerca de 30 anos depois; a peça antiga de argila de Nuzi fica para "Da argila à escrita".
- **"Contar sem números", o destino de cada divergência do relatório de fontes (30/12/2026):**
  - vão ao capítulo, com o nome de quem defende cada versão: se os pirahãs fazem a correspondência um a um com mais de três coisas, e por quê, e quantas posições tem a contagem pelo corpo no Estreito de Torres (o capítulo dá a série de 19 e avisa que outras ilhas e outros informantes davam séries diferentes);
  - o artigo de Oppenheim leva o ano de 1959, que está na capa da revista guardada pelo JSTOR; o 1958 do resumo no site de Urkesh fica de fora, porque nada mais o confirma;
  - fica de fora onde acaba a volta dos oksapmins, no dedo mínimo (Saxe) ou no mínimo ou no polegar (Craig): as duas fontes dão 27 posições, e o capítulo só usa o total e o meio, no nariz;
  - a dúvida entre 48 e 49 na peça de Nuzi vai para "Da argila à escrita", onde a peça é o assunto.
- **"O osso de Ishango", o que as fontes mudaram (29/12/2026):**
  - a idade é "entre 25 mil e 20 mil anos atrás, pela idade das camadas do sítio", com a ressalva de que nenhuma fonte traz uma datação do próprio osso; de Heinzelin o julgava bem mais novo;
  - o livro não o chama de o mais antigo: o de Border Cave, que é o mesmo osso de Lebombo, tem mais de 40 mil anos;
  - o que se afirma é o objeto (cabo de osso com quartzo na ponta e cerca de 168 riscos, em grupos, em três colunas); contagem, jogo com números, base 12 e calendário lunar são hipóteses, com o nome de quem as propôs; sai a de segurar melhor o objeto, sem fonte;
  - a figura usa as quantidades de 1957 e marca os grupos duvidosos;
  - os 90 mil anos citados por Pletser (2012) e por Pletser e Huylebrouck (2016) ficam de fora: os dois textos os dão como possibilidade, e não como medida do osso;
  - o estudo de 2026, com réplicas do osso, entra como o teste da leitura numérica (30/12/2026): os participantes erraram demais para um uso exato, mas os próprios autores dizem que eles não tinham prática com riscos e que a função do osso continua em aberto. O capítulo não diz que o teste derrubou a contagem.
- **"O osso de Ishango", o destino de cada divergência do relatório de fontes (30/12/2026):**
  - vão ao capítulo, com o nome de quem defende cada versão: quantos riscos há e em que grupos, a idade e a camada do osso, e se os riscos são uma contagem;
  - a data que de Heinzelin adotou é a do relatório dele; as de Huylebrouck e da linha de apoio da *Scientific American* ficam de fora, porque são resumos de terceiros;
  - fica de fora se o espaço regular entre os riscos indica enfeite ou registro: textos com a participação de d'Errico dizem as duas coisas, e o capítulo só usa como pista a troca de instrumento;
  - ficam de fora os harpões achados na camada, porque o capítulo não fala deles;
  - Marshack é chamado de jornalista, como em Huylebrouck e em Rosenberg; o "arqueólogo de Harvard" do folheto do museu fica de fora, porque Huylebrouck conta que o posto em Harvard veio depois.
- **"Contar em grupos", o que as fontes mudaram (29/12/2026):**
  - a ligação da base 10 com os dez dedos é hipótese; o que se afirma é que em muitas línguas os nomes de alguns números vêm de mãos e pés, com um dialeto do yuki, da Califórnia, que contava de quatro em quatro, como contraexemplo (redação acertada em 30/12/2026);
  - ninguém sabe ao certo por que 60: o capítulo traz os divisores e, como palpite antigo, a junção de dois sistemas; a explicação de Neugebauer pelos pesos e medidas entra como hipótese que Powell recusa e que, segundo Høyrup, Thureau-Dangin já tinha afastado em 1932 (acrescentada em 30/12/2026); a contagem nas falanges sai, porque nenhuma fonte aberta a mostra entre os sumérios;
  - o "quatre-vingts" entra como vestígio da contagem por vinte, com a origem discutida, sem a herança gaulesa;
  - segundo Lombardi, o minuto nasceu na divisão do grau, com técnicas vindas dos babilônios, e só séculos depois entrou no uso diário; o capítulo não diz que os babilônios dividiram a hora, mas conta que Cajori, em 1919, registrava essa versão, porque as duas fontes contam origens diferentes (acrescentado em 30/12/2026).
- **"Contar em grupos", o destino de cada divergência do relatório de fontes (30/12/2026, revisto em 31/12/2026):**
  - vão ao capítulo, com o nome de quem defende cada versão: o que é uma base (Chrisomalis e Comrie), como o 60 chegou à hora (Cajori e Lombardi), as hipóteses sobre a escolha do 60 e a contagem pelos dedos que leva ao quatro ou ao oito (Dixon e Kroeber, Bender e Beller, e Comrie);
  - a origem do vinte no francês vai como discutida, com a avaliação de Price; quem o teria levado à França (celtas ou normandos, como a Academia Francesa acha possível, ou povos de língua parente do basco, que Garczyński lembra) fica de fora, porque Avanzi e Thibault recusam a origem gaulesa e nenhuma fonte decide;
  - ficam de fora quem fundou e quem deu nome aos Quinze-Vingts (a Academia Francesa diz que São Luís fundou a casa; Avanzi e Thibault, que Luís XI lhe deu o nome) e a data exata: o exercício só usa o século XIII, da prefeitura de Paris, e o número de membros;
  - fica de fora a data de cerca de 2000 a.C. que Lombardi dá à base 60: Friberg e Høyrup a põem no quarto milênio a.C., e Powell dá 2050 a.C. à escrita por posição, e não à contagem;
  - fica de fora a frase do MacTutor de que a junção de 12 e 5 talvez seja a explicação mais aceita, porque a mesma página diz que nenhuma convenceu.
- **"Os sinais que se somam", o que as fontes mudaram (29/12/2026):**
  - a demonstração vale só para a hieroglífica comum e até 999 999; a hierática entra em um parágrafo, como a saída egípcia para escrever menos;
  - o objetivo dizia "os números grandes ficam longos"; o que alonga é a soma dos algarismos, e 1000 é um sinal só;
  - o 276 é o da contagem de gado de Tutmés III; a figura é dita como redesenho, porque o desenho exato da pedra não foi achado;
  - IIII e VIIII eram mais comuns na Antiguidade que IV e IX; Chrisomalis rejeita que o C e o M tenham nascido de "centum" e "mille", e a origem dos sinais romanos se conta como discussão aberta.
- **"Os sinais que se somam", o destino de cada divergência do relatório de fontes (30/12/2026):**
  - vão ao capítulo, com o nome de quem defende cada versão: o que desenham os sinais de 1 e de 10, a data da maça de Narmer, quão rara é a multiplicação na hieroglífica, a origem dos sinais romanos, quando o M passou a valer mil e desde quando se subtraía;
  - vai também quando o sinal do milhão deixou de ser usado, porque Chrisomalis e Imhausen dão épocas diferentes;
  - vai também o sentido do empréstimo: Chrisomalis dá como quase certo que os sinais romanos menores que mil vieram dos etruscos, e Mommsen dizia que os etruscos tomaram dos romanos ao menos o de 50;
  - fica de fora a data de Sethe para Narmer (3300 a.C.), porque é de 1916, e as fontes recentes do capítulo dão datas mais novas;
  - ficam de fora as outras duas origens que Chrisomalis discute para os números etruscos, a dos gregos de Micenas e a das colônias gregas do sul da Itália: ele não as dá como provadas, e o capítulo, que trata dos sinais romanos, só avisa que a tese discute mais de uma resposta;
  - vai ao capítulo a conta das etiquetas da tumba U-j, quase 200 no verbete de Imhausen de 2026 e cerca de 100, com incisões, no artigo de 2022, com o aviso de que não se sabe se falam do mesmo conjunto;
  - fica de fora o 83 que Cajori lê numa tábua de 130 a.C.: parece ser a pedra de Polla, que traz 84, mas nenhuma fonte liga as duas.
- **"Da argila à escrita", o que as fontes mudaram (29/12/2026):**
  - a sequência é aceita em linhas gerais e contestada como fila; as datas são as de Englund, que as chama de provisórias;
  - as marcas dos envelopes se ligam só aos sinais de número; que as fichas complexas tenham virado palavras é contado como tese de Schmandt-Besserat, com a crítica;
  - em Uruk o sistema de sinais dependia do tipo de coisa contada; quando o número passou a servir para qualquer coisa é contado como divergência, sem escolher data;
  - o envelope de Nuzi não vale como prova, porque é de época que já escrevia; o texto diz 48 pedrinhas, pela nota do achado, e conta que a tabuleta irmã traz 49.
- **"Da argila à escrita", o destino de cada divergência do relatório de fontes (30/12/2026):**
  - vão ao capítulo, com o nome de quem defende cada versão: o começo e o uso das fichas, as fichas complexas dentro dos envelopes, quantos envelopes há e quantos foram abertos, as datas dos envelopes, das tabuletas e da escrita, a quantidade, o uso, o valor como prova e a data do ovo de Nuzi, e quando o número se tornou abstrato;
  - ficam de fora as contagens de envelopes tomografados em Chicago (15, 18 e "mais de 20"), porque só reportagens e um anúncio as dão, e nenhuma fonte aberta traz o resultado;
  - fica de fora o que a página do projeto CDLI diz do sistema de sessenta (só coisas inanimadas): o capítulo segue Woods, que conta também animais e pessoas, porque a página é uma wiki sem autor;
  - as críticas de Friberg e de Michalowski à explicação das fichas não entram: nenhuma das duas resenhas foi consultada;
  - ficam de fora as datas de páginas e reportagens que mudam as dos estudos do capítulo: a de cerca de 7500 a.C. para o começo das fichas e a de cerca de 3200 a.C. para as tabuletas, em páginas da própria Schmandt-Besserat, e os 150 envelopes intactos e a idade do ovo de Nuzi numa reportagem de 2013. O capítulo usa o artigo de 1986 e os estudos de Englund e de Woods.
- **"A posição muda o valor", o que as fontes mudaram (29/12/2026):**
  - o exemplo vem de uma tabuleta real, a NBC 7344;
  - a origem é dita da Mesopotâmia, com as provas mais antigas de cerca de 2112 a 2004 a.C.; o livro chama esses números de babilônicos, e a maioria dos textos com eles é babilônica antiga; "o primeiro sistema posicional conhecido" vai como afirmação de Chrisomalis;
  - o capítulo diz que essa escrita servia às contas, e que animais e trabalhadores se contavam em sistema aditivo;
  - em todo o livro, o número na base 60 se transcreve com dois-pontos (1:15), porque a vírgula se confunde com a decimal;
  - o conceito se chama "passar uma casa", e não "andar uma casa", porque "andar" já é, em "Contar em grupos", o nível de um grupo (decisão do autor, 30/12/2026).
- **"A posição muda o valor", a linha do 75 e o destino de cada divergência do relatório de fontes (30/12/2026):**
  - a linha do 15 da NBC 7344 traz 1 e 15: foi relida nas fotos de Yale e no desenho da página de Stony Brook, e a tabuada irmã do Metropolitan Museum, transcrita na CDLI, traz o mesmo. O capítulo diz que a leitura é do livro;
  - a ficha de Yale dá a tabuleta como inédita, com remissão a Neugebauer e Sachs, *Mathematical Cuneiform Texts*, 1945, p. 22; Melville diz que ela saiu nesse livro. O capítulo não entra nisso, porque a obra não foi consultada;
  - vão ao capítulo, com o nome de quem defende cada versão: a data da origem, se o sistema servia para calcular ou para anotar, se o 1 e o 60 do sistema aditivo eram o mesmo sinal, se o sinal selêucida aparecia no fim do número e quando começa a época selêucida (332 a.C. em Chrisomalis, 300 a.C. em Schlimm e Skosnik);
  - ficam de fora a data de cerca de 400 a.C. que o MacTutor dá ao sinal da casa vazia e os casos discutidos por Fincke, Horowitz e Ratzon: a história desse sinal é do volume sobre o zero;
  - ficam de fora o ano e o rei da tabuleta YBC 1793, em que as fontes divergem: o capítulo só dá o período de Ur III;
  - fica de fora a data que a CDLI dá à tabuada HS 217a, de cerca de 1400 a 1100 a.C., que destoa do intervalo de mais de mil anos sem o sistema: o capítulo dá o intervalo como afirmação de Chrisomalis, com o "ao que parece" dele;
  - ficam de fora o que traz o prisma AO 8865 do Louvre (quadrados e cubos, segundo o museu; raízes, segundo Proust e a CDLI) e o ano do artigo de Rawlinson (1854 ou 1855), porque o capítulo não usa nenhum dos dois;
  - sai a seção 2.5 de Michelle Manes: o capítulo não precisou dela, e a afirmação do primeiro sistema posicional vai só com o nome de Chrisomalis.
- **"O vinte dos maias", o que as fontes mudaram (29/12/2026, revisto em 31/12/2026):**
  - os números maias em casas que sobraram contam só tempo; por isso 47 e 276 são dias, e com duas casas a conta é a da base 20;
  - a terceira casa vale 360; o livro não diz que havia escrita em casas na base 20 pura, porque David Stuart e Chrisomalis não conhecem documento que a mostre. O 400 aparece na fala e no relato de Diego de Landa sobre o cacau;
  - o número real é o 236 do Códice de Dresden, escrito 11 sobre 16. O 16, gasto na página 49, foi conferido nas fotos do original: está nítido nas páginas 46 e 50, e a figura redesenha a 50;
  - a terceira casa de 360 é mostrada com uma soma do próprio códice, 326 + 250 = 576, e não só afirmada;
  - Landa entra pela edição de Tozzer, citada por Chrisomalis, e as cartas de Rafinesque, pelo estudo de George Stuart: as edições no Internet Archive não são fonte do capítulo;
  - os pontos e as barras não são ditos invenção maia: segundo Chrisomalis, os zapotecas já os usavam, com datas discutidas, e os olmecas ficam fora por falta de prova. Se a escrita maia é um sistema posicional completo é contado como divergência.
- **"O vinte dos maias", o destino de cada divergência do relatório de fontes (30/12/2026, revisto em 31/12/2026):**
  - vão ao capítulo, com o nome de quem defende cada versão: a data dos primeiros pontos e barras zapotecas e se a coluna maia é um sistema posicional;
  - ficam de fora as datas da estela 2 de Chiapa de Corzo (de 37 a 34 a.C., conforme o autor, ou 182 d.C., leitura que Milbrath registra) e da estela C de Tres Zapotes (32 ou 31 a.C.), e qual das duas é a mais antiga, porque o capítulo não fala delas;
  - fica de fora se os zapotecas vieram mesmo antes: o estudo de San Bartolo, de Stuart, Hurst e outros, diz que já não se pode apontar uma região só, e Milbrath traz outra data para a estela 12 de Monte Albán. O assunto do capítulo é a escrita maia, e não onde os sinais nasceram; por isso ele só atribui a ordem a Chrisomalis e conta a dúvida sobre a pedra mais antiga;
  - fica de fora como se dizia o 47 numa língua maia, de que há registro de duas formas: o capítulo só dá os exemplos dos Bolles, somados ao vinte já completo;
  - fica de fora quanto Rafinesque se adiantou a Brasseur de Bourbourg: George Stuart fala em mais de meio século, mas as datas de Thompson dão perto de 40 anos.
- **"De uma base para outra", o que as fontes mudaram (29/12/2026, revisto em 31/12/2026):**
  - a conta para quando o quociente é 0, e não quando "não sobra nada": o último resto de 4 000 é 1;
  - o enunciado vale de 1 em diante, com o primeiro algarismo diferente de 0; o zero entra por convenção, numa frase;
  - o exemplo real é o engano de base da tabuleta M. 8613, de Mari, contado por Chambon. A passagem da contagem comum da Mesopotâmia para a escrita em casas não serve de exemplo, porque as duas são de base 60;
  - os dois-pontos entre as casas, até aqui só da base 60, passam a valer neste capítulo para qualquer base, porque a mesma fila de casas é lida em várias; as colunas maias, que não têm uma base só, continuam como no capítulo "O vinte dos maias", com as quantidades separadas por vírgulas;
  - o capítulo não diz quem provou primeiro, porque nenhuma fonte aberta o diz; cita Pascal, em 1654 segundo os editores dele, e Caramuel, em 1670, por tratarem de outras bases. Cauchy não entra, e Harriot, ligado só ao binário nas fontes abertas, fica para o volume do binário;
  - quatro divergências são contadas no texto: a escrita do 0 (Staats o deixa sem casa nenhuma, e o livro escreve 0), a data do texto de Pascal (1654 para os editores, por volta de 1658 para Knuth), quem tratou primeiro das bases em geral (Pascal, para Knuth; Caramuel, na exposição sistemática, para os editores de Pascal) e para que servia a tabuleta M. 7857 (Proust e Chambon);
  - ficam de fora três: Harriot como talvez o primeiro a ter a ideia de base (Strickland), que vai com ele para o volume do binário; a afirmação de Knuth de que Caramuel não traz contas em outras bases, que o original desmente na base 12, porque o capítulo não fala dessas contas; e a de que os babilônios agrupavam por dezenas e centenas no dia a dia (Knuth) ou por sessenta (Ouyang e Proust), porque elas falam de épocas diferentes e o capítulo não trata dessa contagem.
- **"Quantos de cada", o que as fontes mudaram (29/12/2026, revisto em 31/12/2026):**
  - o exemplo dos ossos é o 164, e não o 276, porque nenhuma fonte aberta mostra o sinal de 70 deles;
  - o livro não diz que cada grupo maior pede um sinal novo: há sinais para 10, 100, 1 000 e 10 000, e dali para cima se contam os dez mil;
  - o grupo que falta não era escrito (206 era "dois, cem, seis"); o sinal chinês de zero e a data dele ficam para o volume do zero;
  - as varetas entram em quatro parágrafos curtos, como números montados em casas na hora da conta, com o uso garantido só a partir do século III ou do começo do II a.C.; o cálculo com elas fica fora do livro;
  - cinco divergências são contadas no texto: se a palavra no vão é preferida (Chrisomalis) ou obrigatória (Anicotte) no chinês moderno, se o sinal de 1 ia antes do grupo (Chrisomalis e Anicotte), se os sinais escrevem números ou palavras (Chrisomalis e Djamouri, este só por meio dele), desde quando há varetas (Chrisomalis e Volkov) e se elas foram também uma escrita (Chrisomalis) ou só entraram nas páginas a partir do século X (Chemla). Ficam de fora a da data dos ossos, e o capítulo diz "por volta de 1200 a.C.", e a de desde quando se usa o 零 nos números (Anicotte e Chrisomalis), que é assunto do volume do zero.
- **"Os algarismos da Índia", o que as fontes mudaram (29/12/2026, revisto em 31/12/2026):**
  - o 276 com posição é o da inscrição de Pehowa; a forma exata dos sinais na pedra não foi vista, e a figura, com as formas da coluna de 870 da tabela de Datta e Singh, diz que é reconstruída;
  - o capítulo não diz quando nem quem inventou a escrita por posição; as pedras mais antigas sem disputa são do Camboja e de Sumatra, do ano 604 da era Saka (682 ou 683 d.C.), o que não prova que ela nasceu ali. A placa de 346 (cerca de 595 d.C.) é contada como contestada, e o manuscrito de Bakhshali não entra como prova antiga;
  - a origem dos sinais brami e a influência da Babilônia ou da China são contadas como discussão aberta;
  - a figura das mudanças de forma mostra só o 2 e o 3; do 4 ao 9 há tabelas de formas, e o livro não descreve os passos;
  - nove divergências são contadas no texto: a placa de Mankani (autêntica para Bühler e Datta e Singh, falsa para o editor do *Corpus* IV), a primeira data dentro da Índia (693; de 790 a 792, em Shergadh, que a mesma edição dá como 791 ou 792 numa página e 790 ou 791 em outra; e 876), quando a escrita em casas surgiu (Chrisomalis, Plofker e outros, Datta e Singh), se Aryabhata escrevia assim (Clark e Chrisomalis), a influência da Mesopotâmia ou da China (Filliozat e Lam, por meio de quem os cita, e Chrisomalis), a origem dos números brami (Bühler, Chrisomalis, Datta e Singh, Smith e Karpinski), a data de Nana Ghat (século II ou I a.C.), se os riscos dali eram em pé ou deitados (o texto de Smith e Karpinski, a tabela deles e Datta e Singh) e o ano das pedras do Camboja e de Sumatra, 604 para as edições e Soutif, 605 para Chrisomalis e, na do Camboja, o ano geralmente aceito, segundo Soutif;
  - ficam de fora quatro: se a escrita em casas pode ter nascido no Sudeste Asiático (Kaye, por meio de Chrisomalis, que recusa a dedução dele, mas não exclui o lugar), porque o capítulo já diz que essas pedras não o provam e que o lugar não se conhece; a data de Nasik (séculos I ou II d.C. no texto de Smith e Karpinski, cerca de 100 a.C. numa nota deles), porque Datta e Singh também dão os séculos I ou II d.C., e só a nota destoa; a de Gwalior (876 ou 870, em Folkerts), porque o ano 933 da pedra é certo e só Folkerts dá 870; e a do comentário de Bhaskara I, que o capítulo não cita.

## Perguntas abertas

A que for respondida sai daqui e vira decisão.

- "De uma base para outra": quem primeiro enunciou ou provou que a escrita em cada base existe e é única, e quem criou o método das divisões sucessivas. Já se procurou em Knuth, Pascal, Cantor, Stolz e Strickland; falta Anton Glaser, *History of Binary and Other Nondecimal Numeration*, 1981 (livro impresso, não li). Sem resposta, o capítulo fica como está.
- "Quantos de cada": os sinais de 70 e 90 nos ossos oraculares. Estariam em Redouane Djamouri, ["L'emploi des signes numériques dans les inscriptions Shang"](https://www.persee.fr/doc/oroc_0754-5010_1994_num_16_16_989), 1994, que não li, porque o site recusou o acesso automático. Sem resposta, o capítulo fica como está.
- "Os algarismos da Índia": qual é a primeira data com posição dentro da Índia (as fontes dão 693; de 790 a 792; e 876) e o que se aceita hoje sobre a placa de 346. Estaria em Richard Salomon, *Indian Epigraphy*, 1998, pp. 58–63 (livro impresso, não li). Sem resposta, o capítulo conta a divergência.
