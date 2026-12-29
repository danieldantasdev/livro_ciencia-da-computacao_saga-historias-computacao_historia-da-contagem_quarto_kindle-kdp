# ADR003: a história vai de contar sem números aos algarismos da Índia

- **Situação:** Aceito
- **Data:** 2026-12-29
- **Tarefa:** #1

## Contexto

O livro é um volume da saga Histórias da Computação, e vários assuntos vizinhos têm volume próprio nela: o ábaco, o zero, a álgebra de Al-Khwarizmi, a chegada dos algarismos à Europa e o sistema binário. Sem um começo e um fim combinados, este livro repetiria os outros ou deixaria um buraco entre eles.

## Opções consideradas

1. **Terminar na Índia, quando nove algarismos e um sinal para a casa vazia já bastam para escrever qualquer número:** a história fecha a pergunta do livro, e cada volume vizinho fica com o seu assunto. O leitor não vê aqui como os algarismos chegaram até nós.
2. **Terminar com um capítulo sobre as bases em uso:** liga a história ao presente, mas encosta nos volumes do zero, da chegada à Europa e do binário.

## Decisão

Opção 1. A história começa em contar sem números, com o osso de Ishango como primeiro caso, e termina na Índia. O fio é como escrever números cada vez maiores com poucos sinais. O zero, o ábaco, a passagem pelo mundo islâmico, a chegada à Europa e o binário são só citados. A lista completa do que fica fora está na [especificação do livro](../especificacoes/especificacao-do-livro.md), seção "Fora do escopo".

## Consequências

- O zero aparece só como parte do sistema posicional: o sinal e a data dele ficam para o volume "O zero", mesmo quando a fonte do capítulo os traz.
- As bases que sobrevivem, como os 60 minutos da hora, entram como exemplo, e não como capítulo.
- Mudar o começo ou o fim mexe em outros volumes: antes, passa pela sessão da saga, que cuida das fronteiras.
