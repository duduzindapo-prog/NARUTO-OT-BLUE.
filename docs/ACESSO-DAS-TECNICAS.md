# Acesso dos personagens as tecnicas

O storage `45002` guarda o personagem classico escolhido. Os prototipos de tecnicas verificam esse identificador antes de executar o combate.

| ID | Personagem | Tecnica inicial |
|---:|---|---|
| 1 | Naruto | Rasengan |
| 2 | Sasuke | Katon: Gokakyu |
| 3 | Sakura | Golpe de Chakra |
| 4 | Shikamaru | Kage Mane |
| 5 | Ino | Shintenshin |
| 6 | Choji | Baika no Jutsu |
| 7 | Hinata | Punho Gentil |
| 8 | Kiba | Gatsuga |
| 9 | Shino | Enxame Kikaichu |
| 10 | Rock Lee | Konoha Senpu |
| 11 | Neji | Hakkesho Kaiten |

## Regras atuais

- Personagem escolhido por `!personagem` fica salvo no storage 45002.
- Cada tecnica acima confere o ID antes de executar.
- O sistema de clã continua separado no storage 45001.
- Baika e Konoha Senpu foram mantidos em arquivos individuais para evitar registro duplicado de palavras de conjuracao.
- Estas tecnicas ainda sao prototipos de combate. Efeitos especiais canonicos, outfits, atributos e balanceamento precisam de testes no servidor.

## Proximas integracoes

1. Exigir escolha de personagem antes de liberar tecnicas.
2. Ligar as tecnicas aos niveis e a progressao por missoes.
3. Fazer as habilidades de clã concederem efeitos reais, sem permitir combinacoes indevidas.
4. Integrar a selecao e os outfits no cliente Android.
