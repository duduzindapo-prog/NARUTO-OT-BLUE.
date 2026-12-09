# Primeiras técnicas funcionais — protótipo

Foram adicionados dois scripts RevScriptSys ao overlay do TFS 1.6:

- **Naruto — Rasengan**: técnica de alvo único, desbloqueio no nível 25, custo 45 de mana/chakra e recarga de 28 segundos.
- **Sasuke — Katon: Gōkakyū no Jutsu**: técnica de fogo contra um alvo, desbloqueio no nível 1, custo 16 de mana/chakra e recarga de 10 segundos.

## Importante
- O TFS ainda usa a mana nativa como reserva temporária de chakra. A interface do cliente ainda não foi alterada para exibir “Chakra”.
- Os valores de dano são provisórios e precisam de testes dentro do servidor.
- O script de sintaxe Lua verifica apenas se o código está bem formado; não substitui um teste de jogo.
- Os comandos de fala das técnicas são `rasengan` e `gokakyu`. A configuração de vocações, acesso por personagem e progressão ainda será integrada.
- As técnicas dos demais personagens continuam no catálogo de design; não estão implementadas em combate.
- As sprites/outfits dos personagens ainda serão criadas e registradas numa etapa própria.
