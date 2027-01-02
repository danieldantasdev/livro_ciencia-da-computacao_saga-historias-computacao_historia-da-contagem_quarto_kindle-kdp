# Padrões

As regras que este repositório segue. O agente lê este arquivo antes de mudar algo, e o `revisor-de-codigo` confere o diff contra ele. Uma regra nova entra aqui quando a mesma correção aparece duas vezes (skill `github-fazer-retrospectiva`). Os termos seguem o [glossário](documentacoes/glossario.md).

## Régua de qualidade

| O que | Exigência |
| --- | --- |
| Código ou conteúdo que vai para a `main`, com testes automatizados | Produção: testado, revisado e coerente com o glossário |
| Código ou conteúdo que vai para a `main`, sem testes automatizados | Produção: revisado, coerente com o glossário e conferido do jeito dito na seção Regras (por exemplo, ler o texto contra o glossário ou abrir o aplicativo e percorrer o fluxo); na seção "Como testar" do PR, diz-se que a conferência foi feita |
| Protótipo ou experimento | Fica fora da `main`, numa branch própria; a decisão que ele tomou vira tarefa ou ADR, e o resto é apagado |

## Regras

O teste próprio do livro é o do filtro das referências (`testes/unitarios/referencia-inteira/`). O conteúdo é conferido assim, nesta ordem, em todo PR que muda o texto, uma figura ou o `referencias.bib`, salvo mudança mínima (skill `github-criar-pr`, "Verificação do texto do livro"):

1. o agente `verificador-de-fatos` abre as fontes citadas e confere cada data, nome, número e causa;
2. o agente `verificador-de-matematica` refaz as contas e as demonstrações, quando o PR muda matemática: fórmula, conta, enunciado, demonstração, figura de matemática, exercício, o "Em outras palavras" ou frase que diz o que vale para todo número, toda base ou todo sistema;
3. o agente `revisor-de-texto` confere o texto contra este arquivo e o glossário;
4. o autor lê e aprova o texto.

O CI gera o EPUB e o PDF e roda as conferências de texto em cada PR. As regras abaixo são só deste livro e vêm das decisões da [especificação](documentacoes/especificacoes/especificacao-do-livro.md).

| Regra | Como conferir |
| --- | --- |
| O que um achado prova fica separado do que é hipótese, e a hipótese leva o nome de quem a propôs, quando uma fonte o diz | Ler cada afirmação sobre um achado e perguntar se a fonte a prova ou a propõe |
| Cena inventada e exemplo montado pelo livro são ditos assim ao leitor, e a cena inventada traz ao lado um caso real | Procurar cada exemplo sem fonte e achar a frase que avisa |
| O número na base 60 se transcreve com dois-pontos (1:15) em todo o livro, porque a vírgula se confunde com a decimal | Ler cada número babilônico do texto, das figuras e do gabarito |
| O sinal antigo que nem todo leitor digital sabe mostrar entra como figura; redesenho e reconstrução são ditos assim na legenda | Abrir o EPUB no Kindle Previewer e procurar sinal que virou quadrado vazio; ler as legendas |
| Fonte com licença que proíbe o uso comercial serve só para conferir: o livro não copia texto, tabela nem figura dela | Ler a licença de cada fonte de que o livro reproduz algo |
| O relatório de fontes, com as citações, fica só na máquina; na issue-mãe vai a versão sem elas | `git ls-files documentacoes/especificacoes/relatorios-de-fontes` volta vazio |

## Testes

Estas regras valem onde o repositório tem testes automatizados. Sem eles, a régua de qualidade diz como o conteúdo é conferido, e o `revisor-de-codigo` confere o diff contra essa linha.

- Comportamento novo ou corrigido ganha um caso de teste. O teste de um erro é escrito antes da correção e falha sem ela.
- O teste prova o comportamento pela interface (opções, entrada e saída), não repete o código.
- Ferramenta externa simulada no teste (como o `gh`, uma API ou o relógio) tem um modo de falha, e há um caso em que ela falha: a falha de uma ferramenta nunca vira sucesso. A entrada ganha casos de valor vazio, de caminho com espaço e de valor que não é o esperado.
- Antes do PR, muda-se o código numa cópia (tirar uma condição, trocar um erro por sucesso, trocar uma opção) e confere-se que o teste cai; o que não cai é caso que falta. Há pelo menos uma mudança tentada para cada condição, filtro e saída de erro do que foi mudado. Cada alternativa (`a|b`, `[bB]`) e cada parte opcional (`-?`) de uma expressão regular, e cada padrão de um `case`, conta como uma condição. Contam também cada opção que muda o resultado de um filtro (o `-x` e o `-F` do `grep`, o `-n 1` do `head`) e cada repetição de uma expressão regular (`+`, `*`, `{2,}`); trocar o texto procurado não vale pela opção. O PR lista as mudanças tentadas e o que cada uma mostrou.
- Teste que confere uma linha ou frase de um arquivo limita a busca à seção que a deve conter (por `sed -n` entre dois títulos), e não ao arquivo inteiro; na cópia mudada, a linha em outra seção ou a coluna vazia faz o teste cair. A busca que prova a ausência de uma frase olha o arquivo inteiro.
- Script que monta texto com `$(...)` confere os insumos antes de criar qualquer coisa, e a falha de leitura não vira texto vazio. O caso de falha de uma ferramenta simulada prova a causa (a ferramenta foi chamada e nada de sucesso foi impresso), e não só o código de saída.

## Scripts

Estas regras valem onde o repositório tem scripts de shell.

- POSIX `sh`, começando por `#!/bin/sh`, sem recursos de bash. O `/bin/bash` do macOS é a versão 3.2.
- JSON lido com `jq`. Script de hook sem a ferramenta de que precisa falha aberto: não bloqueia nada.
- Se o script tem teste, ele roda também com o dash, o `sh` do CI do Linux, antes do PR (`dash testes/unitarios/testar-x.sh`). O `echo` do dash interpreta a barra invertida do texto, então o teste grava o que recebeu com `printf '%s\n'`, nunca com `echo`.
- Nunca token, senha ou chave em arquivo, commit ou comando: usar o login do `gh`.

## Trabalho

- Uma tarefa, um PR. Item da tarefa que não foi feito sai da tarefa e vira outra tarefa; o PR que a conclui leva `Closes #N`.
- Tarefa e PR sempre têm milestone `vX.Y.Z · Tema`.
- Todo PR passa pelo agente `revisor-de-codigo` antes de abrir (o do loop autônomo, o do Dependabot e o de quem contribui de fora, antes do merge), salvo mudança mínima, e a seção "Revisão" diz o commit revisado e o destino dos achados, ou a dispensa e o motivo (skill `github-criar-pr`, "Revisão de código").
- O mesmo PR atualiza o `CHANGELOG.md` (seção "Não lançado") e os documentos que a mudança afeta.
- Mudança grande tem a spec num arquivo de `documentacoes/especificacoes/` (skill `github-criar-spec`), para o qual a issue-mãe aponta. Mudou o comportamento que uma spec descreve: o mesmo PR atualiza a spec.
- O motivo de uma correção vai no commit e no PR, não em comentário no código. Comentário explica o que o código não deixa claro.
- Termo novo em texto, skill ou CHANGELOG entra no `documentacoes/glossario.md` no mesmo PR, e uma ideia nunca tem dois nomes.
- Documento, diagrama ou skill que cita um passo de outra skill ou de um comando o chama pelo nome, nunca pelo número: a renumeração desatualiza a citação. Número só vale dentro do arquivo que numera os passos.

## Diagramas

| Regra | Como conferir |
| --- | --- |
| O diagrama de arquitetura é Mermaid, em arquivo `.md` de `documentacoes/diagramas/<tipo>/`; só as pastas de tipo ficam ali (`contexto`, `conteineres`, `processos`, `sequencias`, `estados`, `dados`, `linhas-do-tempo`) | `ls documentacoes/diagramas` |
| Cada arquivo traz o título, a pergunta que o diagrama responde, o bloco Mermaid, a legenda e a linha "Última conferência: AAAA-MM-DD"; os rótulos seguem o glossário e ficam em português | A skill `documentacao-criar-diagramas` cria no formato; o `revisor-de-codigo` confere o diff |
| Todo diagrama está na tabela do `README.md` de `documentacoes/diagramas/`, por assunto | O `revisor-de-codigo` |
| Mudou a arquitetura ou o processo que um diagrama mostra: o mesmo PR atualiza o diagrama e a data | O `diagramas-listar --base origin/<branch padrão>`, comando do plugin `base`, lista os diagramas tocados, e o item "Diagramas conferidos" do corpo do PR traz o nome de cada um. A lista não vê o diagrama que mostra o que mudou e não cita o caminho na linha "Descreve:", nem se o desenho está certo |

## Portas sem volta

Mudanças que não se desfazem com um revert pedem revisão atenta e são marcadas no PR, com o rótulo `revisão: porta sem volta` e a seção "Porta sem volta". Os tipos estão na tabela da skill `github-planejar-qa`; aqui ficam só os exemplos deste repositório:

- enviar o livro à KDP, ou trocar nele a capa ou o número do volume (tipo "Fora do repositório"): o arquivo volta com um revert, mas o que já chegou ao leitor não;
- fechar uma versão no `CHANGELOG.md` e mesclar o PR (tipo "Histórico"): o merge cria a tag e o release, com os dois EPUBs e o PDF, que qualquer pessoa pode baixar, porque o repositório é público;
- pôr no git um relatório de fontes, ou outro texto com direitos de terceiros (tipo "Histórico"): apagado depois, ele continua no histórico público.

A publicação da versão que o fechamento dispara é marcada nele, pela skill `github-mesclar-pr`, e o pedido de merge dado sabendo que publica vale como a leitura.

## Regras do texto do livro

As seções "Código do livro" a "Termos e língua" e "Referências cruzadas do livro" valem para os capítulos, os apêndices e o prefácio (a de estrutura, só para os capítulos e os apêndices), e o `revisor-de-texto` confere o diff contra elas. A coluna "Como conferir" cita os `conferir-*.sh` do repositório central, que o job `conferencias` do `livro.yml` roda em cada PR. O script confere a forma; se a fonte sustenta a frase, só a leitura diz. As conferências ligadas estão na tabela "Conferências de texto". A seção "Regras", do começo do arquivo, fica para o que é só deste livro.

## Conferências de texto

| Conferência | Situação no livro novo |
| --- | --- |
| `termos`, `aspas`, `siglas`, `versoes`, `fontes` e `referencias` | Ligadas desde o começo |
| `citacoes` | Ligada, com a primeira entrada do `codigos-fontes/referencias.bib` |
| `status` | Ligada; a versão "em andamento" é a que está em "Agora" no `ROADMAP.md` |
| `glossario` | Ligada, com o glossário para o leitor, `codigos-fontes/apendices/c-glossario.qmd`, que traz um verbete em negrito por termo e a linha "- São N termos" no resumo |
| `apendices` | Ligada, com a linha do tempo (`codigos-fontes/apendices/a-linha-do-tempo.qmd`, com a coluna "Cap." em referência cruzada) e a lista de fontes (`d-fontes.qmd`) |

As dez estão ligadas: a entrada `conferencias` do `.github/workflows/livro.yml` é `todas`.

## Código do livro

| Regra | Como conferir |
| --- | --- |
| Todo exemplo de `codigos-fontes/codigo/` tem um teste em `testes/integracoes/` que o executa e confere a saída que o capítulo mostra; o que o CI não consegue rodar entra em `testes/exemplos-sem-teste.txt`, com o motivo | A regra 4 de arquitetura do repositório central confere que o teste existe. Ela só vê o exemplo que tem pasta própria em `codigo/` e só lê teste em `.cs` ou `.sh` que traga o nome da pasta entre aspas duplas; se o teste cobre a saída, só a leitura diz |
| O bloco que o capítulo mostra é igual ao arquivo executado, salvo os comentários; o que mostra só uma parte é anunciado como "trecho", com as linhas na mesma ordem e sem alteração | Comparar o bloco com o arquivo, linha a linha |
| O texto diz com que versão da linguagem ou da ferramenta o exemplo foi executado, e não que ele "só usa recursos" dessa versão, o que a execução não prova | `conferir-versoes.sh` acusa "só usa recursos" e variantes |
| Nome de função, tipo ou variável citado no texto é igual ao do código do capítulo | Procurar no arquivo do exemplo cada nome citado |

## Fontes e afirmações

| Regra | Como conferir |
| --- | --- |
| Toda afirmação sobre o que aconteceu (data, número, nome, causa) tem fonte consultada e citada com `[@chave]`; fonte que não foi consultada não entra no `referencias.bib` | A regra 2 de arquitetura do repositório central confere que a chave existe; revisão do diff do `.bib` |
| A citação cobre só o que a fonte diz: a fala vai para quem falou, o que a fonte permite concluir mas não afirma é escrito como interpretação ("a leitura do livro é que..."), e datas diferentes em dois documentos aparecem como a data de cada um | Para cada `[@chave]`, ler o trecho da fonte que sustenta a frase |
| Frase com duas ou mais chaves deixa cada uma junto da parte que ela sustenta | Ler cada fonte contra a sua parte da frase |
| Fonte consultada só em parte só sustenta o que está na parte consultada | Para cada fato, achar o trecho consultado |
| Fonte consultada por subagente volta com o trecho que apoia cada fato, o autor e a data tirados da página; fato sem trecho não entra no capítulo | Pedir o trecho junto com o fato |
| Toda entrada do `.bib` tem autor (`author`, `editor` ou `organization`), chave única e endereço que não se repete em outra chave, é citada em algum texto e, se for `@online`, tem `urldate` | `conferir-fontes.sh` |
| Fonte consultada numa cópia do Internet Archive tem o `url` da cópia, e não o do site original, que sai do ar | `conferir-fontes.sh`, quando a `note` diz que a leitura foi na cópia; abrir o endereço antes de incluir a entrada |
| O campo `note` descreve a fonte (tipo, idioma, o que a página não traz), e não como ela foi consultada | Ler os `note` |
| A obra que o livro só conhece por quem a cita leva o aviso "Este livro não consultou X.", e a que ele só teve em parte, "Este livro consultou só o resumo de X." (ou o trecho, ou a parte aberta). O aviso é uma frase própria, sem chave, logo depois da frase do fato. A frase do fato traz a chave da fonte consultada e, quando a obra só é conhecida por quem a cita, o nome dele. O aviso vem na primeira vez que o capítulo usa a obra, e um aviso pode reunir mais de uma. A obra aberta por inteiro, de que se usaram algumas páginas, não o pede. Tabuletas, inscrições, leis e outros textos antigos sem autor conhecido não contam como obra: a fonte deles é o estudioso ou o catálogo que os traz | Para cada autor ou obra que o texto cita sem chave própria, e para cada fonte de que o relatório diz que só o resumo ou um trecho estava aberto, achar o aviso e ler se é o certo dos dois, sem chave, logo depois da frase do fato, na primeira vez, e se essa frase traz quem cita a obra; `grep -rnE -e "consultou" -e "só conhece" codigos-fontes/capitulos codigos-fontes/apendices codigos-fontes/index.qmd` lista os avisos escritos, e a leitura diz quais fogem da frase |
| Quando nenhuma fonte documenta um fato, o texto diz isso ao leitor numa frase direta ("Nenhuma fonte do capítulo documenta X."). O livro "consultou" a fonte, e não a "leu", e não traz marca de processo ("a verificar", "fonte lida", "subagente", "prompt"); o relato da busca vai no PR | `grep -rniE -e "a verificar" -e "fontes? lidas?" -e subagente -e prompt codigos-fontes/capitulos codigos-fontes/apendices codigos-fontes/index.qmd` volta vazio, salvo quando a palavra é o assunto do texto |
| Quando as fontes discordam, o texto conta a divergência, com o nome de quem defende cada lado e a chave da fonte que o mostra, e não escolhe um deles sem fonte que decida. Cada divergência que o relatório de fontes registra vai para o capítulo ou para as "Decisões" da especificação, com o motivo de ficar fora do texto; as que tratam do que o capítulo não usa podem ir juntas, numa linha só | Ler a parte do relatório de fontes sobre as que discordam e achar o destino de cada item: no capítulo, com o nome e a chave de cada lado e, se o texto escolhe um, a fonte que decide; ou nas "Decisões", com o motivo; sem o relatório, que só existe na máquina, ler o capítulo contra o bloco dele na especificação e as "Perguntas abertas", e dizer isso no PR |
| Citação literal só na língua original, com `[@chave]`, no máximo uma por capítulo e com até 15 palavras; tradução e paráfrase vão sem aspas. Aspas continuam permitidas em frase discutida num exemplo ou exercício, em título de obra e em termo mencionado | `conferir-aspas.sh` acusa a segunda citação e a tradução entre aspas; o tamanho, só a leitura confere |
| A paráfrase e a tradução mantêm, na mesma frase, a ressalva da fonte ("muitas vezes", "provável", "parece") e não ampliam o alcance do que ela diz; "para Fulano" não substitui a dúvida do próprio Fulano; em texto jurídico ou de especificação, também não soltam o advérbio nem o modal do original ("may", "must", "reasonably") | Reler cada paráfrase e cada tradução ao lado do trecho da fonte, à procura da ressalva ou do modal que sumiu, que foi para outra frase ou que "para Fulano" escondeu, e do alcance que cresceu |
| "Sempre", "nunca", "nenhum", "só" e palavras parecidas entram numa afirmação quando a fonte diz o mesmo, com essas ou outras palavras, ou quando uma conta, uma definição ou uma demonstração as prova. Se é o autor da fonte que não conhece um caso, a frase diz que é ele ("Fulano não conhece nenhum") | `grep -rnwi -e sempre -e nunca -e jamais -e nenhum -e nenhuma -e ninguém -e só -e apenas -e somente -e todos -e todas -e qualquer codigos-fontes/capitulos codigos-fontes/apendices codigos-fontes/index.qmd` lista as mais comuns; em cada afirmação, achar a fonte, a conta, a definição ou a demonstração que a sustenta, e ver se quem não conhece o caso é só o autor da fonte. O absoluto dito de outro jeito ("é certo", "não se misturavam") só a leitura acha. "Nenhuma fonte do capítulo documenta X" se confere no relatório de fontes |
| Fonte da própria empresa que fala do número de usuários, da adoção ou do mérito do seu produto é dita assim na primeira citação ("os números são da própria empresa"); documentação de versão e de data não precisa da ressalva | Ler cada citação de página de empresa que traga número de adoção ou elogio |
| Página sem autor, texto consultado em cópia de terceiros e documento sem data própria são ditos assim ao leitor na primeira menção (no último caso, com a data da consulta) | Ler a primeira menção de cada uma dessas fontes |
| Palavra de tempo relativo ("hoje", "atualmente", "recente") traz a data da consulta ("em dezembro de 2026"), também em título, objetivo e resumo | `conferir-versoes.sh` acusa a palavra sem ano na mesma frase; se a data é a da consulta, só a leitura diz |
| Data de acervo, de catálogo ou de arquivo não vale como data de lançamento, e um intervalo de versões não é a data de um recurso: o texto diz o que a data é e data o recurso pela versão em que ele entrou | Ler cada data tirada de catálogo e cada intervalo de versões |
| Título de seção só afirma o que a fonte sustenta; a causa entre dois fatos vai no corpo, como interpretação | Ler cada título contra a fonte do primeiro parágrafo |
| Prefácio, descrição de venda e divulgação só afirmam o que está nos capítulos | Procurar cada afirmação nos capítulos |
| A frase em que o livro fala de si (o que reúne, o que conta, que regra segue) só fica se vale em todos os casos; se não vale, diz o limite, como em "as principais" ou "quando uma fonte o diz". Vale também para a página da coleção. Aqui a prova é a contagem ou a leitura do próprio livro, e não uma fonte | Em cada frase dessas, procurar um caso que a desminta: contar o que ela conta e, na que diz "cada", "todo", "sempre" ou "quando", abrir os casos, a começar pela página em que ela está. A mesma frase dita em outro lugar (objetivo, resumo, prefácio) leva o mesmo limite. `grep -rniE -e "o livro" -e "este livro" -e "o capítulo" -e "cada capítulo" -e "cada linha" -e "cada verbete" -e "cada entrada" -e "cada termo" -e "as? tabela" -e "as? lista" -e "as? coluna" -e "o texto" -e "tod[oa]s? " -e "cada livro" -e "do autor" codigos-fontes/index.qmd codigos-fontes/colecao.qmd codigos-fontes/apendices` lista as mais comuns; a dita de outro jeito e a dos capítulos, só a leitura acha |
| Fato corrigido (data, número ou nome, inclusive o nome dado a uma fonte, como "artigo" ou "trabalho de congresso") muda junto em prefácio, capítulos, resumos, objetivos, tabelas, figuras, exercícios, gabaritos e apêndices, no campo `note` do `referencias.bib`, na especificação, no `documentacoes/glossario.md`, no plano das figuras e na seção "Não lançado" do `CHANGELOG.md`. A afirmação repetida neles muda também, mesmo dita com outras palavras. Antes de igualar duas frases que divergem, conferir qual das duas está certa, nos outros capítulos que tratam do assunto e na fonte inteira, ou no que dela abre; se nenhuma estiver, corrigir as duas; se as fontes discordam ou nenhuma documenta o fato, não se escolhe uma das frases, e vale a regra desse caso. Na frase que diz que não se sabe algo, o que se confere é o alcance: o que, exatamente, não se sabe | `grep -rni --exclude-dir=_book --exclude-dir=.quarto --exclude-dir=relatorios-de-fontes "<valor antigo>" codigos-fontes documentacoes CHANGELOG.md` só acha o que não trata do fato, ou uma versão já publicada do CHANGELOG. Para o nome dado a uma fonte, abrir também cada lugar que cita a chave dela e a `note` da entrada. A afirmação dita com outras palavras só a leitura acha: procurar o assunto dela em todos esses lugares. Antes de igualar, achar na fonte o trecho que sustenta a frase que fica e procurar, no resto dela, nas outras fontes do assunto e nos outros capítulos, o que a desminta; sem trecho que sustente nenhuma das duas, corrigir as duas |

## Figuras

| Regra | Como conferir |
| --- | --- |
| Toda figura do miolo segue a seção "Estilo das figuras" | Gerar o PNG com o `gerar-figura.sh` do repositório central (`sh <clone-do-central>/codigos-fontes/testes-de-livro/gerar-figura.sh codigos-fontes/figuras nome`), abrir cada figura e vê-la também em escala de cinza |
| Toda figura tem legenda com a fonte, texto alternativo em português (`fig-alt`) e referência `@fig-...` no texto, e só redesenha o que o capítulo já afirma | A regra 6 de arquitetura do repositório central confere que a imagem existe, que tem `fig-alt` e que toda figura citada foi definida; figura que nenhum texto cita, a fonte e os fatos são leitura |
| O `fig-alt` descreve só o que o desenho mostra (os rótulos, as formas e a ordem), sem dado nem relação a mais | Ler o `fig-alt` ao lado da figura |
| Figura e tabela vizinhas não repetem o mesmo conteúdo: a tabela só fica se trouxer dado que a figura não traz; ao tirá-la, as citações dela vão para a legenda, e nenhuma frase continua apontando para ela | Ler a tabela do trecho antes de pôr a figura; `grep -rni -e "tabela acima" -e "tabela abaixo" -e "tabela anterior" codigos-fontes/capitulos codigos-fontes/apendices codigos-fontes/index.qmd` só acha tabela que existe |
| A figura tem até uns 12 elementos, contados com os rótulos. Sinais, pontos, riscos ou desenhos repetidos, juntos, que se leem como uma única quantidade contam como um elemento, e não um a um; moldura e linha de ligação não contam. Passou disso, vira duas, salvo quando dividir separa o que o leitor precisa ver junto para comparar, contar, consultar ou conferir uma soma: a figura fica inteira, e o plano das figuras traz a conta dos elementos e o motivo. Na sequência de passos de um algoritmo, a conta é outra: até 4 passos, um por linha, e até uns 8 itens por passo. Termo estrangeiro fica como o capítulo o escreve, sem itálico | Contar os elementos, com os rótulos e por grupo; passou de 12, achar a conta no `documentacoes/plano-das-figuras.md` e ver se o motivo é um dos que a regra aceita; no algoritmo, contar os passos e os itens de cada um |
| O nome do arquivo, que vira a referência `@fig-...`, não leva termo da coluna "Evitar" do glossário | `conferir-termos.sh` |

## Estilo das figuras

| O que | Como é |
| --- | --- |
| Forma | Diagrama ou fluxo geométrico, sem personagem nem enfeite |
| Cores | Fundo da figura branco e tons da família da cor da coleção, a da capa, em vez de uma cor fixa: `#17120B` no texto e nos números comuns; `#5C4010` nos números e rótulos de destaque, que incluem as datas; `#946A24` no desenho (sinais, riscos, pontos e os contornos que fazem parte dele); `#CDB37C` só como apoio, em linhas, preenchimentos e no contorno dos quadros de apoio, e nunca em texto; `#FBF5E6` no fundo desses quadros de apoio |
| Escala de cinza | Nada depende só da cor: o destaque usa tamanho, preenchimento e negrito |
| Letra | Inter (licença OFL 1.1), em 34 px numa figura de 1000 px de largura; o `InterVariable.ttf` do pacote de https://rsms.me/inter/ fica em `codigos-fontes/capa/fontes/` com o nome `Inter.ttf` e a licença ao lado (`OFL-Inter.txt`), e é de lá que o `gerar-figura.sh` o lê |
| Arquivos | O SVG em `codigos-fontes/figuras/` é a fonte, e o PNG gerado dele, com a mesma largura, é o que o livro usa, porque o SVG isolado não leva a letra; largura e altura pares |
| Figura de matemática | Um destes tipos: figura geométrica, reta numérica, gráfico de função (curva para valor contínuo, pontos para valor inteiro, eixos com nome), árvore, grafo ou algoritmo passo a passo, com o estado a cada passo; medida, valor e ordem iguais aos do texto |
| Gráfico de dados | Vale para número pesquisado (mercado, adoção, desempenho). Só de barras, horizontais ou agrupadas: eixo começando em zero, valor escrito em cada barra e, com duas séries, uma preenchida e outra só com contorno; sem pizza nem dispersão |
| No EPUB | O `codigos-fontes/templates/epub.css` centraliza a figura e a legenda e usa a largura toda da tela, para a letra ser legível no celular; o `width` escrito no capítulo vale só no PDF |

Mudar o estilo depois de publicar um volume obriga a refazer as figuras publicadas.

Fora das figuras, a mesma família de tons vale para o texto do livro: títulos (partes, capítulos e seções), índice e links, inclusive as citações, em `#5C4010` no PDF e em `#946A24` no EPUB, e linhas de tabela em `#946A24` no PDF e, no EPUB, em `#CDB37C`, com a do cabeçalho em `#946A24`. No EPUB, títulos, índice e links usam o mesmo tom no modo claro e no escuro, sem regra para o escuro: o contraste do `#946A24` é de 4,8 para 1 no fundo branco e de 4,35 para 1 no preto, um pouco abaixo dos 4,5 recomendados para texto pequeno. O texto corrido fica preto; no modo escuro do EPUB, a cor dele é a do leitor digital. A cor do PDF fica no `codigos-fontes/_quarto.yml`, e a do EPUB, no `codigos-fontes/templates/epub.css`.

## Estrutura do capítulo

| Regra | Como conferir |
| --- | --- |
| O capítulo traz, nesta ordem, objetivos, conteúdo, exemplos, resumo e exercícios com gabarito; no conteúdo, um caso concreto vem antes da teoria formal. Os apêndices dispensam exemplos e exercícios | `grep -L "^## Resumo" codigos-fontes/capitulos/*.qmd` volta vazio; leitura do capítulo |
| Cada objetivo corresponde a uma seção ou a um exemplo que o capítulo entrega e tem um item no resumo | Ler os objetivos contra as seções e o resumo |
| Todo exemplo resolvido traz a resposta, que responde a tudo o que o enunciado pergunta, e todo exercício tem gabarito; resposta que é um fato cita a fonte | Contar os exemplos e os exercícios contra as respostas |
| Número anunciado no texto ou no enunciado ("seis lições", "três termos") confere com os itens, a tabela, o código e o gabarito | Contar os itens |
| O capítulo tem pelo menos um exercício de aplicar o que ensinou. Nenhuma pergunta de exercício repete a de um exemplo nem pede uma resposta que o capítulo já traz pronta, no texto, num exemplo, numa tabela, numa figura ou no resumo; usar fatos do capítulo para resolver um caso novo ou corrigir uma frase vale, desde que a resposta não seja quase a cópia de um trecho dele | Marcar o exercício de aplicar; procurar no capítulo, antes dos exercícios, cada resposta do gabarito e, nos exemplos, cada pergunta |
| O exercício cobra o conteúdo: não pergunta como o autor pesquisou, conferiu ou testou, e o gabarito não traz resultado de teste do autor | `conferir-versoes.sh` acusa "teste automatizado" nos exercícios e no gabarito; o resto é leitura |
| O parágrafo tem uma ideia principal e até três chaves `[@chave]`; legenda de figura, lista e resposta de exercício ficam fora da contagem | `conferir-citacoes.sh`; ler os parágrafos com mais de cinco linhas |
| O título do apêndice é numerado pelo Quarto: sem "Apêndice A" digitado e sem `.unnumbered` | `grep -n "^# " codigos-fontes/apendices/*.qmd` |
| O glossário para o leitor traz os termos do `documentacoes/glossario.md` com a mesma definição, sem instrução de quem escreve; os termos que são só do projeto ficam em `codigos-fontes/scripts/glossario-so-do-projeto.txt` | `conferir-glossario.sh` confere os nomes; as definições, só a leitura |
| Cada linha de tabela de apêndice se entende sozinha: a própria linha apresenta a pessoa, o lugar e a era de que fala, sem depender de outra linha ("também", "outra equipe", "os testes"), e a data discutida traz o nome de quem a defende, quando uma fonte o diz. Uma frase antes das tabelas pode dizer o que vale para muitas linhas: que o ano sem "a.C." é depois de Cristo, ou que são de estudiosos os nomes que só acompanham uma data, uma opinião ou um estudo. Quem age na linha, e não é o autor do estudo, é apresentado nela; o autor da obra que a própria linha cita dispensa apresentação | Ler cada linha com as outras cobertas e responder: quem é a pessoa, onde fica o lugar, de que era é o ano, de quem é a data e de que objeto ou estudo se fala |
| Outro volume da saga só aparece como remissão ("fica para o volume sobre X"), sem dizer o que ele contém nem se já foi publicado | Ler cada menção a outro volume |
| Volume de outra saga também só aparece como remissão: a primeira no texto corrido de cada capítulo traz título, volume e saga (como em "*Título*, volume N da saga *Nome da saga*"); nas seguintes basta "volume N" ou, sem número confirmado, o título, e o resumo pode repetir o título e a saga. Volume sem número confirmado é citado sem o número, e a remissão não diz o que o outro livro contém nem se já foi publicado | Ler cada menção a livro de outra saga; o número só vale se a lista das sagas o declara definitivo ou com a data em "Número confirmado pelo autor em", na especificação daquele livro |

## Matemática

O livro é técnico e traz a matemática formal, e quem não a domina também o acompanha. As regras valem para todo trecho com fórmula, definição, teorema ou conta, e a dos casos extremos, também para a frase geral do texto corrido; o capítulo de exemplo do [modelo de livro](https://github.com/danieldantasdev/claude-code-vertical_marketplace-skills-agents-hooks_personal-toolkit_github-actions_posix-sh-2024/blob/main/codigos-fontes/plugins/base/modelos/livro/quarto/codigos-fontes/capitulos/01-introducao.qmd) do repositório central mostra a forma, e a skill `livro-escrever-matematica` dá o roteiro de escrita.

| Regra | Como conferir |
| --- | --- |
| Duas leituras: cada conceito traz, nesta ordem, o problema concreto, a imagem, o exemplo com números, a parte formal e "Em outras palavras", uma ou duas frases simples sobre o que ela disse. Conceito em que a imagem não ajuda ou engana fica sem ela, e o PR diz por quê | Ler o trecho pulando a parte formal: o fio não se perde |
| A imagem e o "Em outras palavras" ajudam a entender e não substituem a demonstração: não afirmam mais do que ela prova, e o texto avisa quando a imagem mostra só um caso | Ler cada um contra o enunciado |
| Definição, teorema e demonstração vão nos blocos do Quarto (`::: {#def-...}`, `::: {#thm-...}` e `::: {.proof}`), que os numeram e nomeiam. O conceito auxiliar que cabe numa frase pode ser explicado no texto, em negrito, salvo quando um enunciado depende dele; o enunciado diz todas as hipóteses | `grep -rn -e "^\*\*Teorema" -e "^\*\*Definição" -e "^\*\*Demonstração" codigos-fontes/capitulos` volta vazio; leitura |
| Definição, teorema, gabarito com conta e frase geral (a do texto, do resumo ou do fecho que diz o que vale para todo número, toda base ou todo sistema) são testados por um programa nos casos extremos: o zero, o um, os valores nos limites do que o enunciado aceita, o negativo, quando ele fala em número inteiro, e, em número escrito, a casa ou o grupo que falta. O que não cabe num programa é conferido à mão nos mesmos casos. O caso que falha muda o enunciado ou a frase, ou vira hipótese dita ali mesmo ("de 0 em diante") | O PR diz, de cada definição, teorema, gabarito com conta e frase geral que o diff cria ou muda, quais dos casos da coluna ao lado foram testados (e, do que falta, por que não cabe), o que o teste mostrou e o que mudou no que falhou. `grep -rniE -e "tod[oa] número" -e "tod[oa] base" -e "todo sistema" -e "qualquer número" -e "qualquer base" -e "qualquer sistema" -e "cada número" -e "cada base" -e "um jeito só" -e "uma escrita só" codigos-fontes/capitulos codigos-fontes/apendices codigos-fontes/index.qmd` lista as frases gerais mais comuns; a dita de outro jeito, só a leitura acha |
| Exemplo e exercício de matemática seguem a "Estrutura do capítulo". O exemplo começa pela pergunta em negrito e mostra a conta até a resposta; o gabarito traz o caminho, e não só o resultado. O que o texto cita pelo número vai no bloco `::: {#exm-...}` ou `::: {#exr-...}` | Resolver cada um sem olhar a resposta e comparar |
| A demonstração diz o motivo de cada passo. A que fica de fora é anunciada no texto, com a fonte onde está | Seguir passo a passo, perguntando "por quê?" |
| Símbolo é explicado antes do primeiro uso em cada capítulo ou na mesma frase, com um exemplo em números, inclusive os comuns (somatório, logaritmo, piso, potência). Para a letra que dá nome a algo (`n`, `x`), basta dizer o que ela é; `+`, `-`, `=`, a barra de divisão, os parênteses e a vírgula decimal dispensam explicação | Listar os símbolos de cada fórmula e achar a explicação |
| A notação da época aparece ao lado da moderna, cada uma dita como tal, e a da época tem fonte | Ler cada trecho que mostra notação antiga |
| Fórmula é escrita em LaTeX (`$...$` na linha, `$$` em destaque), e nunca como imagem: ela sai como texto (MathML) no EPUB, e acompanha a letra e o modo escuro do leitor. O cifrão fica colado à fórmula (`$n < 10$`, e não `$ n < 10 $`), e `\(...\)` e `\[...\]` não valem: o Quarto não os lê como fórmula | O job `construir` do CI falha com comando que o Quarto não converte, como `\cfrac`, e com cifrão separado da fórmula (`formula-quebrada-reprova: true` no `livro.yml`). Os parênteses e colchetes com barra ele não vê: `grep -rnF -e "\(" -e "\[" codigos-fontes/capitulos` só pode achar código |
| Fórmula em destaque tem linhas curtas, de até uns 30 símbolos, para caber no celular e no PDF: a longa é quebrada com `aligned`, e o motivo do passo vai no texto, não numa coluna ao lado | Abrir o PDF e o EPUB no Kindle Previewer, na tela de celular; nenhuma conferência pega a fórmula cortada |
| Só leva número (`{#eq-...}`) a fórmula que o texto cita com `@eq-...`; o decimal usa vírgula entre chaves (`3{,}7`) e o número de cinco algarismos ou mais, espaço fino (`10\,000`) | `grep -rnoE "[{]#eq-[A-Za-z0-9_-]+" codigos-fontes/capitulos` e procurar a citação de cada uma |
| Toda conta, inclusive a dos exemplos e a do gabarito, foi refeita por quem não a escreveu ou por um programa | O PR diz como cada conta foi conferida |

## Termos e língua

| Regra | Como conferir |
| --- | --- |
| Português do Brasil, norma culta, sem anglicismo desnecessário | Leitura do capítulo |
| Frase ou linha de tabela inserida, movida ou cortada não tira a referência da vizinha: o pronome ("ele", "esse", "a", "dela") ou o verbo sem sujeito que passou a apontar para outra coisa é trocado pelo nome | No `git diff origin/main -- codigos-fontes`, em cada frase ou linha de tabela inserida, movida ou cortada, reler a própria e a seguinte (na tabela, a linha seguinte), também no lugar de onde a movida saiu, e dizer a que nome aponta cada pronome e cada verbo sem sujeito; se não é o que a frase quer dizer, pôr o nome |
| Os termos seguem o [glossário](documentacoes/glossario.md): termo novo entra primeiro nele, e termo da coluna "Evitar" não aparece no texto; o nome antigo de um termo, citado de propósito, vai em itálico | `conferir-termos.sh`; termo a evitar com condição entre parênteses se confere na leitura |
| O tamanho da base se escreve com algarismos ("base 10", "base 60"), e não por extenso ("base dez"), também nas figuras, nas tabelas e na especificação; nome de arquivo e de referência (`@fig-...`), que o leitor não vê, fica de fora | `conferir-termos.sh` acusa "base dez"; `grep -rnwiE --exclude-dir=_book --exclude-dir=.quarto --exclude-dir=relatorios-de-fontes -e "bases? dois" -e "bases? três" -e "bases? quatro" -e "bases? cinco" -e "bases? seis" -e "bases? oito" -e "bases? dez" -e "bases? doze" -e "bases? dezesseis" -e "bases? vinte" -e "bases? sessenta" codigos-fontes documentacoes` só acha a coluna "Evitar" do glossário |
| Sigla vem com a expansão na primeira ocorrência em texto corrido de cada capítulo, apêndice e prefácio, mesmo que um capítulo anterior já a tenha explicado; nome próprio de produto não leva expansão | `conferir-siglas.sh` confere a forma da expansão; se ela está certa, só a leitura diz |
| Termo em inglês vai em itálico, com a tradução na primeira ocorrência, salvo nome próprio | Leitura do capítulo |
| Remissão a tabela leva artigo feminino ("A @tbl-..."), porque o Quarto escreve "Tabela N"; o mês de maio não se abrevia | `grep -rnwi -e "o @tbl" -e "um @tbl" -e "do @tbl" -e "no @tbl" -e "ao @tbl" -e "pelo @tbl" codigos-fontes --include="*.qmd"` volta vazio |
| Há uma linha em branco entre a frase que apresenta uma tabela e a tabela, porque sem ela o Quarto não resolve a remissão | O job `construir` do CI falha com referência não resolvida (`referencia-nao-resolvida-reprova: true` no `livro.yml`) |
| Tabela de capítulo tem até quatro colunas, para caber na tela do leitor | Contar as colunas |

## Diagramas do livro

Valem as regras da seção "Diagramas" acima, com estas a mais para o livro.

| Regra | Como conferir |
| --- | --- |
| As figuras do miolo do livro ficam fora da regra dos diagramas de arquitetura | Elas ficam em `codigos-fontes/figuras/`, e `documentacoes/diagramas/` só traz diagrama de arquitetura |
| Frase de legenda com "hoje", "atual" ou "ainda não" traz o ano | `conferir-versoes.sh`, que não lê o bloco Mermaid |
| A linha da data e o índice de diagramas são conferidos no CI do livro | A regra 8 de arquitetura do repositório central (`codigos-fontes/testes-de-livro/regra-08-diagramas.sh`) |

## Referências cruzadas do livro

| Regra | Como conferir |
| --- | --- |
| Capítulo se cita pela referência cruzada, com o hífen (`capítulo [-@sec-...]`), e nunca com o número digitado: o número muda quando a ordem muda | `conferir-referencias.sh` acusa o número digitado e a letra de apêndice |
| Depois de capítulo, apêndice, seção, tabela ou figura, a referência leva o hífen: o Quarto já escreve a palavra, e sem o hífen o livro sai com "capítulo Capítulo 6" | `codigos-fontes/testes-de-livro/conferir/conferir-citacoes.sh` do repositório central, no job `conferencias`, quando a entrada inclui `citacoes` |
| Título não leva referência a capítulo, seção, tabela nem figura, porque os marcadores do PDF perdem o número; a remissão vai numa frase abaixo dele | `conferir-referencias.sh` |
