#!/bin/sh
# Testa codigos-fontes/templates/referencia-inteira.lua com parágrafos como os que o Quarto entrega ao filtro.
# Uso: sh testes/unitarios/referencia-inteira/testar.sh   (precisa do quarto ou do pandoc)
# Sem nenhum dos dois, avisa e passa, porque o job de unitários do CI não os instala; com EXIGIR_PANDOC=1, reprova.
set -u

raiz=$(CDPATH='' cd -- "$(dirname -- "$0")/../../.." && pwd)
filtro="$raiz/codigos-fontes/templates/referencia-inteira.lua"
if command -v quarto >/dev/null 2>&1; then converter() { quarto pandoc "$@"; }
elif command -v pandoc >/dev/null 2>&1; then converter() { pandoc "$@"; }
elif [ "${EXIGIR_PANDOC:-}" = 1 ]; then echo "FALHOU sem quarto nem pandoc"; exit 1
else echo "pulado: sem quarto nem pandoc"; exit 0; fi
falhas=0

# caso <descrição> <formato> <bloco de entrada, na notação native do Pandoc> <saída inteira esperada>
caso() {
  if saida=$(printf '[%s]' "$3" | converter -f native -t "$2" --wrap=none --lua-filter "$filtro" 2>&1) && [ "$saida" = "$4" ]; then
    printf 'ok     %s\n' "$1"
  else
    printf 'FALHOU %s\n  esperado: %s\n  saída:    %s\n' "$1" "$4" "$saida"
    falhas=$((falhas + 1))
  fi
}

elo() { printf 'Link ("",["quarto-xref"],[]) [Str "%s"] ("#%s","")' "$1" "$2"; }
ref() { printf 'RawInline (Format "latex") "\\\\ref{%s}"' "$1"; }
a() { printf '<a href="#%s" class="quarto-xref">%s</a>' "$1" "$2"; }
nbsp=$(printf '\302\240')
tres=$(elo 3 sec-a)
sec=$(ref sec-a)

# EPUB
caso "EPUB: capítulo" html "Para [Str \"No\",Space,Str \"capítulo\",Space,$tres,Str \".\"]" "<p>No $(a sec-a 'capítulo 3').</p>"
caso "EPUB: espaço que não quebra, no mesmo trecho" html "Para [Str \"Capítulo\\160\",$tres]" "<p>$(a sec-a "Capítulo${nbsp}3")</p>"
caso "EPUB: espaço que não quebra, em trecho separado" html "Para [Str \"capítulo\",Str \"\\160\",$tres]" "<p>$(a sec-a "capítulo${nbsp}3")</p>"
caso "EPUB: quebra de linha no texto-fonte" html "Para [Str \"capítulo\",SoftBreak,$tres]" "<p>$(a sec-a 'capítulo 3')</p>"
caso "EPUB: parêntese fica fora do link" html "Para [Str \"(capítulo\\160\",$tres,Str \")\"]" "<p>($(a sec-a "capítulo${nbsp}3"))</p>"
caso "EPUB: colchete fica fora do link" html "Para [Str \"[capítulo\",Space,$tres,Str \"]\"]" "<p>[$(a sec-a 'capítulo 3')]</p>"
caso "EPUB: dois sinais antes da palavra" html "Para [Str \"([capítulo\",Space,$tres]" "<p>([$(a sec-a 'capítulo 3')</p>"
caso "EPUB: apêndice, com letra" html "Para [Str \"apêndice\",Space,$(elo B sec-b)]" "<p>$(a sec-b 'apêndice B')</p>"
caso "EPUB: apêndices, com letra e número" html "Para [Str \"Apêndices\",Space,$(elo A.10 sec-b)]" "<p>$(a sec-b 'Apêndices A.10')</p>"
caso "EPUB: seção" html "Para [Str \"seção\",Space,$(elo 3.12 sec-c)]" "<p>$(a sec-c 'seção 3.12')</p>"
caso "EPUB: seções" html "Para [Str \"Seções\",Space,$(elo 3.1 sec-c)]" "<p>$(a sec-c 'Seções 3.1')</p>"
caso "EPUB: lista, a palavra vai com o primeiro número" html "Para [Str \"capítulos\",Space,$(elo 2 sec-x),Str \",\",Space,$tres,Space,Str \"e\",Space,$(elo 10 sec-y)]" "<p>$(a sec-x 'capítulos 2'), $(a sec-a 3) e $(a sec-y 10)</p>"
caso "EPUB: número sozinho na célula não muda" html "Para [$tres]" "<p>$(a sec-a 3)</p>"
caso "EPUB: outra palavra não entra" html "Para [Str \"item\",Space,$tres]" "<p>item $(a sec-a 3)</p>"
caso "EPUB: palavra que só termina igual não entra" html "Para [Str \"subcapítulo\",Space,$tres]" "<p>subcapítulo $(a sec-a 3)</p>"
caso "EPUB: palavra colada no número, sem espaço, não entra" html "Para [Str \"capítulo\",$tres]" "<p>capítulo$(a sec-a 3)</p>"
caso "EPUB: outra pontuação entre a palavra e o número não entra" html "Para [Str \"capítulo\",Str \":\",$tres]" "<p>capítulo:$(a sec-a 3)</p>"
caso "EPUB: palavra seguida de outros sinais não entra" html "Para [Str \"capítulo:(\",$tres]" "<p>capítulo:($(a sec-a 3)</p>"
caso "EPUB: palavra em destaque não entra" html "Para [Emph [Str \"capítulo\"],Space,$tres]" "<p><em>capítulo</em> $(a sec-a 3)</p>"
caso "EPUB: espaço sem nada antes não muda" html "Para [Str \"\\160\",$tres]" "<p>${nbsp}$(a sec-a 3)</p>"
caso "EPUB: o que vem antes da palavra não se perde" html "Para [Str \"grupos.\",Space,Str \"Capítulo\\160\",$tres]" "<p>grupos. $(a sec-a "Capítulo${nbsp}3")</p>"
caso "EPUB: link que já traz a palavra não a repete" html "Para [Str \"da\",Space,$(elo 'Figura\160\&2.1' fig-a)]" "<p>da $(a fig-a "Figura${nbsp}2.1")</p>"
caso "EPUB: palavra antes de link que já a traz não entra" html "Para [Str \"capítulo\",Space,$(elo 'Capítulo\160\&3' sec-a)]" "<p>capítulo $(a sec-a "Capítulo${nbsp}3")</p>"
caso "EPUB: link que não é referência cruzada não muda" html 'Para [Str "capítulo",Space,Link ("",[],[]) [Str "3"] ("https://exemplo.test","")]' '<p>capítulo <a href="https://exemplo.test">3</a></p>'

# PDF
caso "PDF: capítulo, com o espaço comum" latex "Para [Str \"No\",Space,Str \"capítulo\",Space,$sec,Str \".\"]" 'No \hyperref[sec-a]{capítulo \ref*{sec-a}}.'
caso "PDF: espaço que não quebra continua sem quebrar" latex "Para [Str \"(capítulo\\160\",$sec,Str \")\"]" '(\hyperref[sec-a]{capítulo~\ref*{sec-a}})'
caso "PDF: quebra de linha no texto-fonte" latex "Para [Str \"capítulo\",SoftBreak,$sec]" '\hyperref[sec-a]{capítulo \ref*{sec-a}}'
for par in Figura:fig-a Tabela:tbl-a Definição:def-a Teorema:thm-a; do
  caso "PDF: ${par%%:*}" latex "Para [Str \"${par%%:*}\",Str \"\\160\",$(ref "${par#*:}")]" "\\hyperref[${par#*:}]{${par%%:*}~\\ref*{${par#*:}}}"
done
for par in figuras:fig-a tabelas:tbl-a definições:def-a teoremas:thm-a; do
  caso "PDF: ${par%%:*}" latex "Para [Str \"${par%%:*}\",Space,$(ref "${par#*:}")]" "\\hyperref[${par#*:}]{${par%%:*} \\ref*{${par#*:}}}"
done
caso "PDF: lista, a palavra vai com o primeiro número" latex "Para [Str \"Capítulos\",Space,$(ref sec-x),Space,Str \"e\",Space,$sec]" '\hyperref[sec-x]{Capítulos \ref*{sec-x}} e \ref{sec-a}'
caso "PDF: número sozinho na célula não muda" latex "Para [$sec]" '\ref{sec-a}'
caso "PDF: outra palavra não entra" latex "Para [Str \"item\",Space,$sec]" 'item \ref{sec-a}'
caso "PDF: outro comando com o número da página não muda" latex 'Para [Str "capítulo",Space,RawInline (Format "latex") "\\pageref{sec-a}"]' 'capítulo \pageref{sec-a}'
caso "PDF: comando com texto em volta não muda" latex 'Para [Str "capítulo",Space,RawInline (Format "latex") "\\ref{sec-a}x"]' 'capítulo \ref{sec-a}x'
caso "PDF: comando com texto antes não muda" latex 'Para [Str "capítulo",Space,RawInline (Format "latex") "x\\ref{sec-a}"]' 'capítulo x\ref{sec-a}'
caso "código de outro formato, com o mesmo texto, não muda" html 'Para [Str "capítulo",Space,RawInline (Format "html") "\\ref{sec-a}"]' '<p>capítulo \ref{sec-a}</p>'
caso "PDF: título não muda, para o marcador não perder a palavra" latex "Header 2 (\"\",[],[]) [Str \"Tabela\",Str \"\\160\",$(ref tbl-a)]" '\subsection{\texorpdfstring{Tabela~\ref{tbl-a}}{Tabela~}}'

# Entrada sem nada para juntar
caso "parágrafo vazio" html 'Para []' ''
caso "texto sem referência" html 'Para [Str "capítulo",Space,Str "3"]' '<p>capítulo 3</p>'

if [ "$falhas" -gt 0 ]; then echo "$falhas falha(s)"; exit 1; fi
echo "todos os testes passaram"
