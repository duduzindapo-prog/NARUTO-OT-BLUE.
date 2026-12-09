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
- Vila do Crepúsculo: praça protegida, templo, depot, salão comercial, botica, pátio murado de treino com acesso pela estrada e pequena praça pavimentada para o mercado.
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

O catálogo `darkfantasy/data/spell-progression.json` define quatro habilidades por vocação, distribuídas entre os níveis 8, 14, 22 e 30. O Knight prioriza defesa e combate próximo; o Sorcerer, fogo e energia sombria; o Paladin, ataques à distância e dano sagrado; e o Druid, cura, gelo e controle. As 16 magias já possuem scripts Lua e registros XML no overlay do TFS, com custos, recargas, fórmulas e restrições de vocação. O workflow verifica os arquivos, a sintaxe Lua, a quantidade e a distribuição das magias. **Importante:** ainda precisamos testar efeitos, condições e balanceamento dentro de um servidor em execução.


## Dezesseis magias implementadas no overlay

Cada vocação agora possui quatro magias registradas nos níveis 8, 14, 22 e 30. Knight: **Guarda de Ferro**, **Golpe Pesado**, **Brado de Guerra** e **Muralha de Ferro**. Sorcerer: **Projétil de Brasa**, **Pulso Sombrio**, **Onda Flamejante** e **Tempestade do Vazio**. Paladin: **Disparo Preciso**, **Leque de Flechas**, **Marca Prateada** e **Chuva de Flechas**. Druid: **Toque Restaurador**, **Estilhaço de Gelo**, **Raízes Espinhosas** e **Recuperação Maior**. Os registros incluem custos de mana, recargas, fórmulas e restrições de vocação. O workflow valida os XMLs, palavras únicas, scripts Lua e sua sintaxe, e integra os registros ao `spells.xml` original do TFS durante o empacotamento. **As magias ainda não foram testadas em runtime**; precisamos confirmar os efeitos no jogo e ajustar o balanceamento.


## Progressão de monstros e regiões

O catálogo `darkfantasy/data/monster-progression.json` organiza as caçadas por faixa de nível e define valores iniciais de vida, experiência e tipos de loot. O Bosque dos Corvos concentra criaturas de início; o Cemitério Velho recebe esqueletos; a Cripta Carmesim é o destino de vampiros e do chefe Senhor Carmesim. Esses valores são metas iniciais de balanceamento, não números finais.

Foram adicionadas quatro criaturas originais ao overlay do TFS: **Lobo Sombrio**, **Esqueleto Errante**, **Vampiro Menor** e **Senhor Carmesim**. Elas usam, nesta primeira etapa, sprites base já existentes do TFS (lobo, esqueleto e vampiro), com atributos, ataques e recompensas próprios; ainda não são sprites inéditos. O gerador de mapa inclui pontos de spawn para essas criaturas, e a compilação valida os XMLs, o registro e os spawns.

O gerador agora constrói a Cripta Carmesim como uma dungeon compacta no lado leste do mapa: entrada pelo bosque, duas câmaras conectadas para os Vampiros Menores e uma câmara final para o Senhor Carmesim. Paredes e corredores delimitam o percurso, e os pontos de spawn foram movidos para dentro das salas. O mapa ainda usa uma única camada de piso nesta primeira versão; escadas, níveis subterrâneos, iluminação e decoração temática avançada ficam para uma etapa posterior. O Cemitério Velho agora tem uma área murada própria ao sul da estrada da floresta, com entrada de pedra, corredores livres, marcadores de túmulos e lanternas. Três Esqueletos Errantes aparecem dentro do recinto, mantendo a missão de três eliminações no mesmo local. A validação do workflow confere a presença e o agrupamento dos três spawns. Experiência, dano, vida, loot e comportamento precisam de teste real e ajuste de dificuldade em runtime.


## Progressão de personagem

A evolução de nível usa a curva nativa de experiência do TFS 1.6 e os ganhos por vocação definidos no catálogo padrão do servidor: Knight recebe mais vida e capacidade; Sorcerer e Druid recebem mais mana; Paladin mantém crescimento intermediário de vida, mana e capacidade. Assim evitamos substituir o sistema testado de experiência do motor.

O evento `DarkbloodProgression` avisa quando o personagem alcança os níveis 8, 14, 22 e 30, correspondentes às quatro habilidades iniciais de sua vocação. O comando `!status` mostra vocação, nível, progresso de experiência até o próximo nível, vida, mana e a próxima habilidade prevista. Os scripts e registros foram incluídos no overlay e na validação automática; o funcionamento ainda precisa ser confirmado em runtime.


## Loot e economia inicial

O catálogo `darkfantasy/data/loot-progression.json` documenta as recompensas reais dos quatro monstros originais: Lobo Sombrio, Esqueleto Errante, Vampiro Menor e Senhor Carmesim. Cada entrada registra região, ID do item, chance na escala TFS (0–100000), quantidade máxima e categoria de raridade. O workflow compara o catálogo diretamente com os XMLs dos monstros e confere os IDs no catálogo de itens do TFS, evitando que a documentação fique diferente do loot configurado. As categorias Comum, Incomum e Raro são classificações de design; ainda não existe rolagem de atributos ou equipamento épico aleatório. Chances e quantidades são valores iniciais e precisam de teste em servidor real.

## Segunda missão: Cemitério Velho

Após concluir a caça de três lobos, o Guia libera a missão do Cemitério Velho. O jogador derrota três esqueletos comuns e recebe 250 moedas e duas poções de vida. O progresso usa storages individuais e um evento de morte separado, e o comando `!cemeteryquest` inicia, consulta e conclui a tarefa. A missão só é liberada depois da primeira, evitando pular a progressão. Os scripts são validados por sintaxe Lua no workflow; a recompensa, o evento e o fluxo ainda precisam de teste dentro do servidor em execução.

## Terceira missão: Cripta Carmesim

Depois de concluir a missão do Cemitério Velho, o Guia libera a Cripta Carmesim. O jogador derrota dois Vampiros Menores e, em seguida, o Senhor Carmesim. O comando `!cryptquest` inicia e consulta o progresso e entrega uma recompensa única de 500 moedas e três poções de vida. O evento de morte só avança a etapa correspondente, e o estado de conclusão é gravado antes da tentativa de entrega para impedir repetição da recompensa. Os scripts entram na validação de sintaxe Lua e nos arquivos de registro do TFS. O fluxo completo ainda precisa de teste com servidor e banco de dados em execução.


## Preparação do primeiro teste no Android

A etapa de expansão inicial da cidade foi encerrada com o pátio de treino e a praça do mercado. O foco passa agora para o cliente: o workflow Android foi alinhado à branch `dark-fantasy-reboot`, e o artefato passou a se chamar `darkblood-cliente-android`. O candidato é o OTClient da OpenTibiaBR, fixado numa revisão documentada como compatível com TFS 1.6/protocolo 13.10. O APK só será considerado pronto depois de a compilação terminar e o pacote ser instalado e testado em aparelho Android. Depois disso, conectaremos o cliente ao servidor DARKBLOOD e validaremos login, personagem, movimento, combate e loot.
