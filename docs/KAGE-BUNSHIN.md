# Kage Bunshin — primeiro protótipo

## Implementado
- Técnica registrada como `kage bunshin`.
- Restrita ao personagem Naruto (storage `45002 = 1`).
- Custo provisório de 25 mana (mana representa chakra nesta etapa).
- Até dois clones ativos por Naruto.
- Cada clone dura 30 segundos e desaparece automaticamente.
- Clones são vinculados ao Naruto como summons, não dão experiência nem loot.
- Efeito de aparição e desaparecimento.

## Arquivos
- `data/scripts/spells/naruto/kage_bunshin.lua`
- `data/monster/monsters/clone_das_sombras.xml`
- Registro do monstro em `data/monster/monsters.xml`, inserido durante o workflow de compilação.

## Limitações conhecidas
O monstro usa temporariamente um outfit humano padrão do cliente Tibia. Ainda não existe sprite Naruto exclusivo. O comportamento de combate é o padrão de summon do TFS e precisa ser testado no servidor e no cliente Android. A sintaxe Lua e o XML podem ser validados na CI, mas isso não substitui teste dentro do jogo.
