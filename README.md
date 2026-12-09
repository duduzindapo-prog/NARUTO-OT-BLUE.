# DARKBLOOD — Dark Fantasy MMORPG

MMORPG 2D de fantasia sombria, com jogabilidade clássica inspirada em Tibia.

## Direção
- Mundo medieval sombrio: cidades seguras, florestas amaldiçoadas, criptas e castelos.
- Quatro vocações: Knight, Sorcerer, Paladin e Druid.
- Progressão por experiência, níveis, habilidades, equipamentos e quests.
- Vampiros, esqueletos, lobisomens, aranhas, bruxas e chefes.
- Pixel art top-down usando assets compatíveis e com licença adequada.

## Base técnica
- Servidor: The Forgotten Server (TFS) 1.6.
- Cliente-alvo: OTClient Android; protocolo será confirmado no primeiro build funcional.
- Banco de dados: MariaDB.
- Build: GitHub Actions.

## Estado
A base TFS 1.6 está em processo de compilação neste branch. O projeto agora gera um mapa OTBM inicial com 3.072 tiles no piso 7, Vila do Crepúsculo (town ID 1), praça protegida, templo, depot, prédios reservados para lojas e estrada até o Bosque dos Corvos. O pacote também inclui spawn XML de lobos, aranhas e morcegos, catálogo de vocações/regiões/criaturas, evento de boas-vindas e comando `!darkblood`. A compilação valida os IDs de itens e criaturas contra os dados originais do TFS. Ainda faltam NPCs funcionais, acabamento visual, cliente Android compatível, hospedagem e teste real; ainda não há servidor online nem APK DARKBLOOD publicado.

## Estrutura
- `darkfantasy/`: dados e personalizações do novo jogo.
- `docs/DARKBLOOD-GAME-DESIGN.md`: escopo e decisões.
- `darkfantasy/overlays/`: scripts Lua e registros XML aplicados ao pacote TFS.
- `darkfantasy/map/generate-map.js`: gera o primeiro mapa OTBM e os arquivos de spawn/casas.
- `.github/workflows/compilar-dark-fantasy.yml`: validação e build do pacote do servidor.

Use somente sprites, mapas, sons e outros recursos com licença compatível, preservando os créditos. Este projeto não é afiliado à CipSoft ou a outros titulares de Tibia.
