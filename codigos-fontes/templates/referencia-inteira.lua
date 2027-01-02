-- Põe a palavra dentro do link da referência cruzada: "capítulo 7" vira um link só, no EPUB e no PDF.
-- Roda depois do Quarto ("at: post-quarto" no _quarto.yml), quando a referência já é um Link (EPUB) ou um \ref (PDF).
-- Numa lista ("capítulos 2 e 3"), a palavra vai com o primeiro número, e os outros continuam links só com o número.
-- O espaço entre a palavra e o número continua o do texto: o comum quebra a linha, e o outro não.
-- Título fica como está: nos marcadores do PDF, o \hyperref sumiria com a palavra junto.

local NBSP = "\194\160"

local PALAVRAS = {
  ["capítulo"] = true, ["capítulos"] = true, ["apêndice"] = true, ["apêndices"] = true, ["seção"] = true, ["seções"] = true,
  ["figura"] = true, ["figuras"] = true, ["tabela"] = true, ["tabelas"] = true,
  ["definição"] = true, ["definições"] = true, ["teorema"] = true, ["teoremas"] = true,
}

-- Separa a palavra do sinal que vem colado antes dela, como em "(capítulo".
local function separar(texto)
  local sinal, palavra = texto:match("^([%(%[]*)(.*)$")
  if PALAVRAS[palavra:lower()] then return sinal, palavra end
end

-- Lê o fim do que já foi escrito. Devolve o sinal, a palavra, o espaço e quantos elementos eles ocupam.
local function palavra_antes(saida)
  local ultimo, penultimo = saida[#saida], saida[#saida - 1]
  if not ultimo then return end
  if ultimo.t == "Str" and ultimo.text:sub(-2) == NBSP and ultimo.text ~= NBSP then
    local sinal, palavra = separar(ultimo.text:sub(1, -3))
    return sinal, palavra, pandoc.Str(NBSP), 1
  end
  local espaco = ultimo.t == "Space" or ultimo.t == "SoftBreak" or (ultimo.t == "Str" and ultimo.text == NBSP)
  if espaco and penultimo and penultimo.t == "Str" then
    local sinal, palavra = separar(penultimo.text)
    return sinal, palavra, ultimo, 2
  end
end

local function link_so_com_numero(el)
  return el.t == "Link" and el.classes:includes("quarto-xref") and pandoc.utils.stringify(el.content):match("^[%u%d][%d.]*$")
end

local function juntar(inlines)
  local saida = pandoc.List()
  for _, el in ipairs(inlines) do
    local chave = el.format == "latex" and el.text:match("^\\ref{([^}]*)}$")
    if chave or link_so_com_numero(el) then
      local sinal, palavra, espaco, ocupados = palavra_antes(saida)
      if palavra then
        for _ = 1, ocupados do saida:remove() end
        saida:insert(pandoc.Str(sinal))
        if chave then
          local separador = espaco.t == "Str" and "~" or " "
          el = pandoc.RawInline("latex", "\\hyperref[" .. chave .. "]{" .. palavra .. separador .. "\\ref*{" .. chave .. "}}")
        else
          el.content = pandoc.List({ pandoc.Str(palavra), espaco }) .. el.content
        end
      end
    end
    saida:insert(el)
  end
  return saida
end

return { { traverse = "topdown", Header = function(titulo) return titulo, false end, Inlines = juntar } }
