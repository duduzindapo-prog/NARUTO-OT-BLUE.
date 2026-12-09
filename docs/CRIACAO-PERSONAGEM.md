# Criação de personagem — Naruto OT BLUE

## Fluxo de criação

1. O jogador escolhe um dos 11 personagens iniciais do Naruto clássico.
2. Escolhe um clã disponível ou seleciona **Clã aleatório**.
3. O modo aleatório sorteia um clã válido e mostra o resultado antes da confirmação.
4. O jogador confirma e cria o personagem.
5. O personagem começa no nível inicial; técnicas avançadas são liberadas por nível, missão e treino.

A escolha de personagem e a escolha de clã são separadas. Isso permite, por exemplo, escolher Rock Lee e ainda receber um clã, sem obrigar o personagem a pertencer à família de outro personagem.

## Os 11 personagens iniciais

| Personagem | Identidade de gameplay / habilidade característica |
|---|---|
| Naruto | Resistência e técnica de clones |
| Sasuke | Técnicas de fogo e evolução do Sharingan |
| Sakura | Suporte e controle de chakra |
| Shikamaru | Estratégia e técnicas de sombra |
| Ino | Técnicas mentais e suporte |
| Choji | Força e expansão corporal |
| Hinata | Byakugan e combate preciso |
| Kiba | Combate em dupla com Akamaru |
| Shino | Insetos para rastrear e controlar área |
| Rock Lee | Taijutsu e velocidade |
| Neji | Byakugan e técnicas de pontos de chakra |

As habilidades acima são a identidade inicial de cada personagem; valores, alcance, custo de chakra e cooldown serão balanceados durante os testes.

## Primeira lista de clãs

- Uzumaki — vitalidade e reservas de chakra.
- Uchiha — aptidão para técnicas de fogo e Sharingan, quando desbloqueado.
- Hyūga — percepção e técnicas do Byakugan, quando desbloqueado.
- Nara — técnicas de sombra e controle.
- Akimichi — força e técnicas de expansão.
- Yamanaka — técnicas mentais.
- Inuzuka — rastreamento e combate em dupla.
- Aburame — técnicas com insetos.
- Sarutobi — versatilidade em técnicas ninja.

Clãs e personagens não devem conceder automaticamente todas as técnicas. Habilidades especiais precisam de requisitos de nível, missão ou treinamento.

## Regras de implementação

- O sorteio de clã deve acontecer no servidor, não apenas na interface do cliente.
- O servidor valida a escolha e impede que o cliente envie um clã inexistente.
- O clã sorteado fica salvo no personagem e não muda ao relogar.
- A tela deve mostrar nome, descrição e bônus do clã antes da confirmação.
- Não oferecer troca gratuita ilimitada do clã após a criação.
- A lista de personagens só será marcada como pronta quando os sprites e as animações estiverem integrados e testados no cliente.

## Estado atual

Este documento define o escopo aprovado. A tela, o sorteio, as habilidades e os sprites ainda precisam ser implementados e testados no servidor/cliente.
