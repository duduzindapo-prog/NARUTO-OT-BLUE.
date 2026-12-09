# Progressao inicial dos 11 personagens

A selecao usa o storage `45002`. Cada tecnica implementada confere o ID do personagem antes de executar. O TFS tambem aplica o requisito de nivel configurado em cada Spell.

| Personagem | ID | Tecnica prototipo | Nivel |
|---|---:|---|---:|
| Naruto | 1 | Rasengan | 25 |
| Sasuke | 2 | Katon: Gokakyu | 1 |
| Sakura | 3 | Golpe de Chakra | 1 |
| Shikamaru | 4 | Kage Mane | 1 |
| Ino | 5 | Shintenshin | 1 |
| Choji | 6 | Baika no Jutsu | 1 |
| Hinata | 7 | Punho Gentil | 8 |
| Kiba | 8 | Gatsuga | 12 |
| Shino | 9 | Enxame Kikaichu | 1 |
| Rock Lee | 10 | Konoha Senpu | 1 |
| Neji | 11 | Hakkesho Kaiten | 18 |

## Observacoes de design

- Os niveis sao valores iniciais de teste, nao balanceamento final.
- Naruto ainda precisa receber Kage Bunshin como tecnica inicial; Rasengan permanece como tecnica avancada.
- Neji ainda precisa receber Byakugan como tecnica inicial; Kaiten permanece como tecnica avancada.
- Os conceitos de tecnicas restantes continuam no catalogo `personagens-classico.json`.
- Chakra ainda usa mana do TFS. A interface e a exibicao de chakra serao adaptadas no cliente.
- A verificacao de personagem e servidor-side. A selecao grafica, sprites/outfits e efeitos canonicos completos ainda nao estao prontos.
