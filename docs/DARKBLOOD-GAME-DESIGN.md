# DARKBLOOD — Design inicial

## Visão
RPG online 2D de fantasia sombria, com leitura visual e controles familiares aos MMORPGs clássicos. Atmosfera gótica, interface legível em Android.

## Pilares
1. Exploração e descoberta.
2. Combate simples, com progressão clara.
3. Classes com funções distintas.
4. Loot, equipamentos e melhoria do personagem.
5. Quests, chefes e áreas desbloqueadas gradualmente.

## Vocações
| Vocação | Função | Identidade |
|---|---|---|
| Knight | Linha de frente | Resistência, armas corpo a corpo e escudo |
| Sorcerer | Dano mágico | Fogo, energia e magia sombria |
| Paladin | Distância | Arcos, bestas e precisão |
| Druid | Suporte | Cura, gelo, natureza e controle |

Usar outfits padrão compatíveis; não inventar IDs antes de confirmar os assets no cliente.

## Regiões
- Vila do Crepúsculo: primeiro mapa em construção, com praça protegida, templo, depot e edifícios reservados para lojas/NPCs.
- Bosque dos Corvos: faixa de floresta conectada por uma estrada a leste, com grupos iniciais de lobos, aranhas e morcegos.
- Bosque dos Corvos: caça inicial e quests curtas.
- Cemitério Velho: esqueletos e mortos-vivos.
- Cripta Carmesim: vampiros e chefe.

## Criaturas iniciais
Rat, spider, wolf, skeleton, ghoul, vampire, witch e um chefe vampírico original. Balanceamento após teste.

## Ordem dos sistemas
1. Login, criação de personagem e seleção de vocação.
2. Spawn, mapa inicial e movimento.
3. Combate, experiência, level e skills.
4. Loot, inventário, equipamentos e lojas.
5. NPCs e quests.
6. Regiões, monstros e chefes.
7. Party, guildas e recursos online adicionais.

## Direção visual
Pixel art top-down coerente com Tibia, paleta fria, luz noturna e acentos vermelho-escuros. Usar somente recursos cuja licença permita o uso. Imagens conceituais não contam como sprites prontos.

## Primeiro mapa de teste
O gerador `darkfantasy/map/generate-map.js` cria `darkblood.otbm` com 3.072 tiles no piso 7, registra a cidade como town ID 1 e gera os arquivos XML de spawn e casas. O mapa usa IDs de itens verificados no catálogo do TFS 1.6. O fluxo de build seleciona `mapName = darkblood`.

O spawn inicial também inclui o Guia de Darkblood dentro do templo, com diálogos de orientação sobre vocações, ajuda, área de caça e a primeira missão. A missão inicial pede três lobos no Bosque dos Corvos, acompanha as eliminações por personagem e concede 100 moedas de ouro ao concluir; o comando `!wolfquest` inicia, consulta e entrega a recompensa.

Este é um layout técnico inicial, ainda sem acabamento de bordas, lojas funcionais, quests ou arte própria. A aparência final depende do conjunto de assets do cliente compatível.

## Primeira missão implementada

A missão do Guia usa storages individuais para registrar o estado e a contagem de lobos derrotados. O evento de morte só conta lobos comuns e só para personagens que aceitaram a tarefa. A recompensa é entregue uma única vez. A validação de CI também verifica a sintaxe dos dois scripts Lua da missão.

## Primeiro teste jogável
Entrar, andar pela vila, sair para uma área inicial, derrotar uma criatura, ganhar experiência, pegar loot e voltar à cidade.

## Fora do escopo inicial
PvP complexo, casas, guerras de guilda, dezenas de vocações e mundo enorme. Entram depois que o loop básico estiver estável.
