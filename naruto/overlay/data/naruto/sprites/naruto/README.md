# Entrada de sprites — Naruto clássico

Esta pasta recebe a arte-fonte original/licenciada do primeiro personagem.

## Naruto: especificacao da fonte

- Estilo: pixel art 2D top-down, leitura visual proxima ao Tibia classico.
- Quatro linhas, nesta ordem: sul, oeste, leste, norte.
- Uma coluna por frame; todos os frames com a mesma largura e altura.
- Fundo transparente.
- A arte deve mostrar o Naruto clássico: cabelo loiro espetado, bandana da Folha, jaqueta laranja e azul.
- A quantidade e o tamanho dos frames serao definidos a partir da folha de origem escolhida; nao inventar dimensoes.

## Antes de importar

1. Coloque a PNG-fonte nesta pasta, mantendo uma copia original.
2. Rode `python3 tools/validar_sprite.py caminho.png --frame-width LARGURA --frame-height ALTURA`.
3. Acrescente `--frames-per-direction N` quando a quantidade de quadros estiver definida.
4. Confira manualmente as quatro direcoes e a animacao.
5. Converta/importa usando uma ferramenta que suporte os assets modernos do cliente 13.10.
6. Registre o appearance/outfit no cliente e o lookType correspondente no servidor somente depois do teste.

O validador verifica dimensoes e transparencia da PNG. Ele nao converte arquivos, nao cria frames e nao garante compatibilidade com OTClient.

## Estado

Ainda aguardamos uma spritesheet-fonte compatível e com licença clara. Nenhum ID final foi reservado.
