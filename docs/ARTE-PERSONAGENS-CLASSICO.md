# Direcao de arte — Naruto clássico

## Objetivo
Criar 11 personagens jogáveis com pixel art 2D legível no mapa, mantendo a leitura visual de um MMORPG no estilo Tibia. A arte precisa funcionar em escala pequena, nas quatro direções e durante a caminhada.

## Primeira amostra visual
A primeira exploração visual apresenta Naruto, Sasuke e Sakura em quatro vistas. Ela serve apenas como referência de aparência e paleta: não é um spritesheet final, não tem transparência garantida e ainda não pode ser importada como outfit do OTClient.

## Padrão técnico a validar
- Alvo inicial: células de 32×32 pixels.
- Quatro direções: sul, oeste, leste e norte.
- Animações planejadas: parado e caminhada.
- Fundo transparente, sem sombra ou cenário embutidos.
- Paleta limitada e contorno nítido.
- O tamanho final e a quantidade de frames serão confirmados após validar os assets e a versão do OTClient.

## Ordem de produção
1. Validar o formato real de assets do cliente Android escolhido.
2. Fechar Naruto, Sasuke e Sakura como primeiro trio.
3. Criar os outros oito personagens clássicos.
4. Criar sprites separados para Akamaru e clones.
5. Converter/importar os sprites no pacote de assets do cliente.
6. Registrar os outfits no cliente e no servidor e testar no mapa.

## Regra importante
Não preencher `outfitId` no catálogo enquanto o outfit não estiver realmente dentro dos assets do cliente. Uma imagem de referência ou PNG isolado não cria automaticamente um outfit utilizável no jogo.

A lista completa de conceitos e os requisitos de integração estão em `naruto/overlay/data/naruto/sprite-design-classico.json`.
