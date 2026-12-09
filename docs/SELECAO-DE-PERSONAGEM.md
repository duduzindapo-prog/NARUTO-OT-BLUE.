# Selecao de personagem classico

A primeira versao da selecao e feita pelo comando `!personagem` no servidor.

## Como usar

- `!personagem`: mostra os 11 personagens disponiveis.
- `!personagem naruto`: escolhe Naruto.
- `!personagem sasuke`, `sakura`, `shikamaru`, `ino`, `choji`, `hinata`, `kiba`, `shino`, `rocklee` ou `neji`: escolhe o personagem correspondente.
- `!personagem random`: sorteia um personagem.

A escolha e gravada no storage 45002 e nao pode ser alterada nesta primeira versao. O sistema de cla permanece separado no storage 45001.

## Limites atuais

- Esta e uma selecao por comando, nao uma janela grafica de criacao de personagem.
- O comando salva a escolha, mas ainda nao aplica outfit, atributos exclusivos ou bloqueio de jutsus por personagem.
- A integracao com a interface Android e a validacao de compatibilidade entre personagem, cla e habilidades ficam para etapas seguintes.
- O elenco e o balanceamento ainda podem ser ajustados antes do teste jogavel.

## Proximo passo tecnico

Ligar a escolha salva ao sistema de habilidades, garantindo que cada personagem tenha acesso apenas ao seu conjunto de tecnicas. Depois integrar os outfits pixel-art e a tela de selecao do cliente.
