# Personagens e outfits — padrão Tibia

## Direção visual

O Naruto OT BLUE usará sprites 2D em pixel art, com câmera superior e proporções compatíveis com o estilo clássico de Tibia.

## Como outfits funcionam

- O servidor controla quais outfits o personagem pode usar e seus identificadores.
- O cliente precisa conter os gráficos correspondentes aos identificadores de outfit.
- Alterar apenas arquivos Lua/XML do servidor não cria uma skin visual.
- O formato e a importação dos gráficos dependem da versão de assets usada pelo cliente escolhido.

## Ordem de produção

1. Validar o cliente e a versão dos assets.
2. Definir uma grade e paleta de pixels consistente.
3. Criar primeiro um ninja original de teste, com quatro direções e animação de caminhada.
4. Integrar os gráficos no pacote de assets do cliente e registrar o outfit no servidor.
5. Testar no jogo antes de produzir o conjunto de personagens.
6. Criar as demais skins e roupas desbloqueáveis.

## Primeira coleção planejada

- Ninja iniciante da Vila da Folha.
- Uniforme padrão de Konoha.
- Roupa de treinamento.
- Variações de clã e roupas especiais.

As artes ainda não estão implementadas no cliente. Este documento registra o padrão e a ordem de integração para evitar criar imagens que depois não funcionem no jogo.
