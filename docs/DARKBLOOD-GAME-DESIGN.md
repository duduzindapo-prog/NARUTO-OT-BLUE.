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

O spawn inicial inclui o Guia de Darkblood no templo e o Armeiro do Crepúsculo no salão comercial ao lado, com loja TFS funcional para equipamentos iniciais. A missão inicial pede três lobos no Bosque dos Corvos, acompanha as eliminações por personagem e concede 100 moedas de ouro ao concluir; o comando `!wolfquest` inicia, consulta e entrega a recompensa.

Este é um layout técnico inicial, ainda sem acabamento de bordas, lojas testadas em runtime, quests testadas em runtime ou arte própria. A aparência final depende do conjunto de assets do cliente compatível.

## Comércio inicial

O Armeiro do Crepúsculo foi adicionado ao salão comercial da vila. Uma segunda construção abriga a Boticária do Crepúsculo, que vende poções pequenas de vida, poções de vida e poções de mana. A loja usa o `ShopModule` padrão do TFS 1.6 e oferece armas simples, escudo de madeira, peças de armadura de couro, arco e flechas, wand e rod. Também compra carne e patas de lobo, criando uma forma inicial de transformar caça em ouro. Os itens e IDs são conferidos contra o catálogo de itens do TFS durante a compilação. A Boticária usa o ShopModule padrão e vende os três consumíveis iniciais; seus IDs também são validados no catálogo. Os preços foram mantidos baixos para a economia inicial; o jogador pode guardar a recompensa da missão para comprar parte do equipamento.

## Primeira missão implementada

A missão do Guia usa storages individuais para registrar o estado e a contagem de lobos derrotados. O evento de morte só conta lobos comuns e só para personagens que aceitaram a tarefa. A recompensa é entregue uma única vez. A validação de CI também verifica a sintaxe dos dois scripts Lua da missão.

## Primeiro teste jogável
Entrar, andar pela vila, sair para uma área inicial, derrotar uma criatura, ganhar experiência, pegar loot e voltar à cidade.

## Fora do escopo inicial
PvP complexo, casas, guerras de guilda, dezenas de vocações e mundo enorme. Entram depois que o loop básico estiver estável.


## Equipamento inicial por vocação

No primeiro login, cada personagem recebe um conjunto único, entregue uma única vez e controlado por storage: Knight recebe clava e escudo; Sorcerer recebe wand e spellbook; Paladin recebe arco e flechas; Druid recebe rod e spellbook. Todos recebem proteção básica de couro. Os IDs dos itens são conferidos contra o catálogo TFS 1.6 na compilação. A entrega está implementada em script, mas ainda precisa de teste dentro de um servidor em execução.

A Boticária do Crepúsculo fica na construção ao sul do salão comercial e vende três poções iniciais. Seu NPC foi incluído no XML de spawn gerado pelo mapa.


## Progressão inicial de habilidades

O catálogo `darkfantasy/data/spell-progression.json` define quatro habilidades planejadas para cada vocação, distribuídas entre os níveis 8, 14, 22 e 30. O Knight prioriza defesa e combate próximo; o Sorcerer, fogo e energia sombria; o Paladin, ataques à distância e dano sagrado; e o Druid, cura, gelo e controle. O catálogo é validado na compilação quanto às quatro vocações, quantidade de habilidades, ordem dos níveis e integridade dos dados. **Importante:** nesta etapa as habilidades estão especificadas como conteúdo de design; ainda não estão registradas nem testadas como magias utilizáveis no servidor TFS. A próxima etapa é implementar os scripts e registros reais de cada magia, com custos, efeitos e restrições por vocação.


## Primeiras magias jogáveis implementadas

Foram adicionadas quatro magias iniciais ao overlay do TFS, uma por vocação, todas liberadas no nível 8: **Guarda de Ferro** (Knight, reforço temporário de escudo), **Projétil de Brasa** (Sorcerer, dano de fogo à distância), **Disparo Preciso** (Paladin, dano sagrado à distância) e **Toque Restaurador** (Druid, cura própria). Cada magia possui custo de mana, intervalo de recarga, fórmula baseada nos atributos do personagem e restrição de vocação. O workflow valida os XMLs, verifica palavras únicas, confere os arquivos Lua e sua sintaxe, e integra os registros ao `spells.xml` original do TFS durante o empacotamento. As quatro magias ainda precisam de teste em runtime para confirmar efeitos e balanceamento dentro do jogo.
