# Habilidades — Naruto clássico

Este documento define a primeira geração jogável do NARUTO OT BLUE. A seleção usa somente técnicas e características associadas à fase clássica (Parte I), incluindo técnicas que aparecem mais tarde nessa fase.

## Regras de design
- Cada personagem terá três técnicas iniciais/progressivas e uma identidade de combate clara.
- Técnicas são desbloqueadas por nível e/ou missão; não entregar todas no começo.
- Chakra será o recurso temático. Enquanto a interface não for adaptada, o protótipo poderá usar a mana nativa do TFS como reserva temporária.
- Cooldowns, alcance, duração e dano serão ajustados em testes PvE antes de PvP.
- Habilidades de controle mental e imobilização terão duração curta, imunidade temporária após efeito e limites contra chefes.
- Rock Lee usa taijutsu: não deve gastar chakra nas técnicas físicas básicas.
- Naruto e Sasuke recebem Rasengan e Chidori apenas na progressão avançada do clássico.
- Sakura no clássico será focada em controle de chakra, precisão e suporte; não antecipar o estilo de força médica de Shippuden.

## Os 11 personagens
| Personagem | Identidade | Técnicas |
|---|---|---|
| Naruto | clones e explosão de curto alcance | Kage Bunshin, Combo Uzumaki, Rasengan |
| Sasuke | fogo, percepção e investida | Gōkakyū, Sharingan, Chidori |
| Sakura | precisão e suporte | Controle de Chakra, Esquiva Precisa, Apoio ao Time |
| Shikamaru | controle de área | Kage Mane, Prisão das Sombras, Estratégia das Sombras |
| Ino | técnicas mentais e reconhecimento | Shintenshin, Ligação Mental, Foco Sensorial |
| Choji | força e expansão corporal | Baika, Nikudan Sensha, Expansão Parcial |
| Hinata | Byakugan e Punho Gentil | Byakugan, Punho Gentil, Punhos de Leões Gêmeos |
| Kiba | combate em dupla com Akamaru | Jūjin Bunshin, Gatsūga, Marcação Dinâmica |
| Shino | enxame, distração e defesa | Enxame Kikaichū, Clone de Insetos, Defesa de Insetos |
| Rock Lee | taijutsu e portões | Punho Forte, Lótus Frontal, Lótus Primária |
| Neji | Byakugan e defesa giratória | Byakugan, Kaiten, 64 Golpes |

## Skins e sprites
Os 11 personagens terão outfits 2D próprios, em pixel art compatível com Tibia/OTClient. O catálogo reserva `outfitId` como nulo até os sprites serem criados, importados e registrados corretamente no cliente e no servidor. Não usar IDs inventados: cada outfit será atribuído depois da validação do sprite sheet e das direções/animações.

## Estado real
Este é o catálogo de design. Ainda não significa que as técnicas já estejam implementadas em combate. A próxima etapa é transformar as técnicas seguras e compatíveis em spells RevScriptSys do TFS 1.6, testar sintaxe/compilação e só então ligar os outfits.
