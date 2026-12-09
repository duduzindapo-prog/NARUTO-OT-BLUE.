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
A base TFS 1.6 está em processo de compilação neste branch. O pacote inclui catálogo de vocações/regiões/criaturas, evento de boas-vindas, comando `!darkblood` e overlay aplicado sobre os dados originais do TFS. A validação automática confere IDs reais das vocações, arquivos de monstros e XML/Lua. Ainda faltam mapa OTBM próprio, spawn points, cliente Android compatível, hospedagem e teste real; ainda não há servidor online nem APK DARKBLOOD publicado.

## Estrutura
- `darkfantasy/`: dados e personalizações do novo jogo.
- `docs/DARKBLOOD-GAME-DESIGN.md`: escopo e decisões.
- `darkfantasy/overlays/`: scripts Lua e registros XML aplicados ao pacote TFS.
- `.github/workflows/compilar-dark-fantasy.yml`: validação e build do pacote do servidor.

Use somente sprites, mapas, sons e outros recursos com licença compatível, preservando os créditos. Este projeto não é afiliado à CipSoft ou a outros titulares de Tibia.
