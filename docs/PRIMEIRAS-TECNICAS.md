# Primeiras técnicas funcionais — protótipo

Foram adicionados dois scripts RevScriptSys ao overlay do TFS 1.6:

- **Naruto — Rasengan**: técnica de alvo único, desbloqueio no nível 25, custo 45 de mana/chakra e recarga de 28 segundos.
- **Sasuke — Katon: Gōkakyū no Jutsu**: técnica de fogo contra um alvo, desbloqueio no nível 1, custo 16 de mana/chakra e recarga de 10 segundos.

- **Hinata e Neji — Byakugan**: ativação temporária de 30 segundos, com bônus de combate; custo 12 de mana/chakra e recarga de 30 segundos. O script restringe o uso aos personagens 7 (Hinata) e 11 (Neji). A percepção visual especial ainda depende de integração no cliente.

- **Sasuke — Sharingan**: ativação temporária por 25 segundos, com bônus de combate; custo 15 de mana/chakra e recarga de 35 segundos. Nesta primeira versão, exige personagem Sasuke (ID 2) e clã Uchiha (ID 2). A leitura visual de movimentos ainda depende do cliente.

## Importante
- O TFS ainda usa a mana nativa como reserva temporária de chakra. A interface do cliente ainda não foi alterada para exibir “Chakra”.
- Os valores de dano são provisórios e precisam de testes dentro do servidor.
- O script de sintaxe Lua verifica apenas se o código está bem formado; não substitui um teste de jogo.
- Os comandos de fala das técnicas são `rasengan` e `gokakyu`. A configuração de vocações, acesso por personagem e progressão ainda será integrada.
- As técnicas dos demais personagens continuam no catálogo de design; não estão implementadas em combate.
- As sprites/outfits dos personagens ainda serão criadas e registradas numa etapa própria.
