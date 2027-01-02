# livro_ciencia-da-computacao_saga-historias-computacao_historia-da-contagem_quarto_kindle-kdp

Ciência da Computação › Coleção A origem › Saga Histórias da Computação: A História da Contagem: do osso de Ishango aos algarismos da Índia (Quarto, Kindle KDP, pt-BR)

GitHub Project: 29 (Project próprio deste repositório; os comandos do plugin o encontram sozinhos pelo vínculo com o repositório)

As convenções de tarefa, branch, commit e PR vêm do plugin `base@danieldantasdev` (skills `github-criar-tarefa`, `git-criar-branch`, `git-criar-commit` e `github-criar-pr`). Este arquivo guarda só o que é específico deste repositório.

As regras de texto ficam no [PADROES.md](PADROES.md) e os termos do projeto no [glossário](documentacoes/glossario.md). Ler os dois antes de mudar algo.

## Especificação do livro

[documentacoes/especificacoes/especificacao-do-livro.md](documentacoes/especificacoes/especificacao-do-livro.md) diz o que o livro é: público, o que o leitor aprende, capítulos, fontes e nível de matemática. O autor a aprova antes do primeiro capítulo, e toda conversa nova a lê antes de escrever. O livro que já existia quando adotou o padrão não a recebe.

## Planejamento

| Arquivo | O que decide |
| --- | --- |
| [documentacoes/sumario.md](documentacoes/sumario.md) | As milestones, o que cada uma entrega e até quando; os capítulos ficam na especificação, quando há |
| [documentacoes/plano-das-figuras.md](documentacoes/plano-das-figuras.md) | As figuras de cada capítulo, antes do desenho |
| [documentacoes/plano-de-lancamento.md](documentacoes/plano-de-lancamento.md) | O que fazer antes, no dia e depois da publicação |

## Comandos

Dentro de `codigos-fontes/`, com o Quarto instalado (e, para o PDF, uma instalação de LaTeX, como `quarto install tinytex`):

```sh
quarto render --to epub    # EPUB em _book/
quarto render --to pdf     # PDF em _book/
quarto preview             # pré-visualiza com recarga automática
```

## Onde cada coisa roda

- **Build em cada PR:** `.github/workflows/livro.yml`, job `construir` (chama o `modelo-livro-quarto.yml` do central; as opções estão no cabeçalho dele).
- **Testes em cada PR:** `.github/workflows/livro.yml`, job `testes` (chama o `modelo-testes-livro.yml`; as regras 01 a 10 estão em `codigos-fontes/testes-de-livro/` do repositório central).
- **Página da coleção:** `codigos-fontes/colecao.qmd`, depois do prefácio, mostra a coleção, a saga e o volume, cada um com o seu número (o da saga é o da coluna "Na capa" da lista das sagas), e as sagas da coleção. O volume leva o título e o subtítulo do livro, os do `codigos-fontes/_quarto.yml`. Os nomes da coleção e da saga e o número do volume vêm da seção "Coleção, saga e volume" da especificação, em que o volume aparece pelo assunto; livro fora das sagas não tem a página.
- **Título das partes:** no `codigos-fontes/_quarto.yml`, sempre "Parte N · Nome", com o número digitado: o ajuste do PDF tira o número automático, e o "·" separa as duas linhas na abertura da parte. Título sem "Parte N ·" sai sem número e não dá aviso.
- **Capa:** segue a seção "Capa" do `documentacoes/livros/README.md` do repositório central: fundo na cor da coleção, um desenho próprio do livro no centro e o selo com o número do volume. O desenho é um trecho do osso de Ishango, dentro de um quadro, com quatro grupos da coluna do meio (4, 8, 10 e 5, na contagem de Jean de Heinzelin, que no 10 e no 5 tem um risco duvidoso cada um), sobre o 276 em algarismos da Índia, os da figura do capítulo 10.
- **Gerar a capa:** `sh codigos-fontes/capa/gerar-capa.sh volume-1` (só no macOS), com o `dados.env` e o `desenho.svg` da pasta. A lombada muda de largura com o número de páginas: quando ele mudar, trocar o `PAGINAS` do `dados.env` (as páginas do PDF menos a capa e a contracapa) e gerar de novo.
- **Script, modelos e fonte da capa:** ficam em `codigos-fontes/capa/`. O `gerar-capa.sh` não se edita aqui: a fonte única é o repositório central, e a regra 9 reprova a cópia diferente.
- **Capa guardada:** `codigos-fontes/capa/alternativas/a-osso-cheio`, com o osso inteiro, que o autor pediu para guardar e não está em uso. Para gerá-la de novo com o `gerar-capa.sh`, falta pôr em `codigos-fontes/capa/fontes/` a `JetBrainsMono.ttf`, que o script pede em toda alternativa.
- **Capa no PDF e contracapa:** o PDF abre com a capa, e o PDF e o EPUB terminam na contracapa. Os caminhos ficam no `codigos-fontes/_quarto.yml`: o da capa, os dois da contracapa (`contracapa`, do EPUB, e `\arquivocontracapa`, do PDF) e a cor `fundocapa`, a da capa, sem o `#`. Caminho errado não dá aviso: abrir os dois e conferir a primeira e a última página.
- **Fórmulas:** saem como texto (MathML) no EPUB e pelo LaTeX no PDF; as regras estão na seção "Matemática" do [PADROES.md](PADROES.md). O CI reprova a fórmula quebrada; na máquina: `sh <clone-do-central>/codigos-fontes/testes-de-livro/conferir-formulas-do-epub.sh codigos-fontes/_book/<livro>.epub`.
- **Conferências de texto em cada PR:** `.github/workflows/livro.yml`, entrada `conferencias` do job `testes` (os `conferir-*.sh` do central). As dez estão ligadas (`todas`); a lista está na seção "Conferências de texto" do [PADROES.md](PADROES.md).
- **Conferências de texto na máquina:** `sh <clone-do-central>/codigos-fontes/testes-de-livro/executar-conferencias.sh . todas`, na raiz do livro.
- **PNG das figuras:** `sh <clone-do-central>/codigos-fontes/testes-de-livro/gerar-figura.sh codigos-fontes/figuras <nome>` (só no macOS; pede a fonte Inter em `codigos-fontes/capa/fontes/Inter.ttf`, como diz a seção "Estilo das figuras" do [PADROES.md](PADROES.md)).
- **Listas das conferências:** em `codigos-fontes/scripts/`: `capitulos-com-aviso.txt`, `termos-ignorados.txt` e `siglas-dispensadas.txt` nascem vazias, e `glossario-so-do-projeto.txt` já traz os termos de diagrama, de figura e o "Duas leituras", que ficam fora do glossário para o leitor.
- **Publicação depois do merge:** `.github/workflows/publicar.yml` (tag, release e os três arquivos: o EPUB, o EPUB com a capa dentro e o PDF).
- **Links do `referencias.bib`:** `.github/workflows/verificar-links.yml`, toda segunda-feira (`verificar-links.sh` do central).
- **EPUB com a capa dentro, só para ler:** entrada `capa-do-epub` do `modelo-livro-quarto.yml` (`gerar-epub-com-capa.sh` do central), ligada no `livro.yml` e no `publicar.yml`. O EPUB que vai à KDP é o que não tem a capa.
- **Ajuste do EPUB depois do render:** `codigos-fontes/templates/ajustar-epub.sh`, ligado por `post-render` no `_quarto.yml` (cópia do `ajustar-epub.sh` do central; a regra 28 confere que são iguais). Ele agrupa no índice do EPUB os capítulos por parte (`part:`), que o Quarto só monta no PDF, e põe a contracapa na última página.
- **Referência inteira clicável:** `codigos-fontes/templates/referencia-inteira.lua`, filtro ligado em `filters` no `_quarto.yml`, com `at: post-quarto`, põe a palavra dentro do link ("capítulo 7"), no EPUB e no PDF. Ele só junta as palavras da lista `PALAVRAS`: tipo novo de referência, como a equação, entra nela e no teste.
- **Citações clicáveis:** `link-citations: true`, no `_quarto.yml`, liga cada citação à entrada dela na lista de referências, no EPUB e no PDF.
- **Teste do filtro:** `sh testes/unitarios/referencia-inteira/testar.sh`, com o Quarto ou o Pandoc instalado. No CI, quem o roda é o job `filtro` do `.github/workflows/livro.yml`, que instala o Quarto; no job de testes unitários ele avisa e passa.
- **Começo da leitura no EPUB:** o mesmo ajuste o marca no primeiro capítulo de `capitulos/`, que precisa de um título `#` no próprio arquivo, e não no `title:` do YAML. O ajuste usa o `jq`.
- **Publicação na KDP:** `documentacoes/publicacao-kdp.md` guarda as decisões e a regra do que nunca se escreve num repositório público (nota do painel, ASIN, royalties).
- **Diagramas:** `documentacoes/diagramas/` (índice no README da pasta; a regra 8 do central confere o índice e a data). O modelo já traz quatro: da fonte ao livro, da tarefa ao release, publicar depois do merge e do EPUB ao painel.
