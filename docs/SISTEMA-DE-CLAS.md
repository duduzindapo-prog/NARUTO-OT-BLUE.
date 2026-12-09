# Sistema de clãs — implementação inicial

## O que já funciona no servidor

O primeiro módulo usa uma talkaction do RevScriptSys do TFS 1.6:

- `!clan` ou `/clan`: mostra instruções e lista de clãs, caso o personagem ainda não tenha escolhido.
- `!clan random`: sorteia um dos nove clãs no servidor.
- `!clan uzumaki`, `!clan uchiha`, `!clan hyuga`, `!clan nara`, `!clan akimichi`, `!clan yamanaka`, `!clan inuzuka`, `!clan aburame` ou `!clan sarutobi`: escolhe diretamente.
- Depois da escolha, o identificador fica salvo no storage do personagem (chave 45001). Relogar não apaga a escolha.
- O servidor não permite trocar o clã novamente nesta primeira versão.

## Balanceamento planejado

| Clã | Especialidade inicial |
|---|---|
| Uzumaki | Vitalidade e reservas de chakra |
| Uchiha | Afinidade com Katon e evolução do Sharingan |
| Hyūga | Percepção e técnicas do Byakugan |
| Nara | Controle e técnicas de sombra |
| Akimichi | Força e expansão corporal |
| Yamanaka | Técnicas mentais e suporte |
| Inuzuka | Rastreamento e combate em dupla |
| Aburame | Rastreamento e controle com insetos |
| Sarutobi | Versatilidade em técnicas ninja |

Nesta primeira entrega, a especialidade é informativa: os bônus numéricos e jutsus ainda não foram conectados ao combate. Isso evita conceder vantagens que ainda não foram testadas.

## Teste no jogo

1. Entre com um personagem que ainda não escolheu clã.
2. Digite `!clan` para conferir a lista.
3. Digite `!clan random` ou escolha um nome.
4. Digite `!clan` novamente: o servidor deve informar o clã salvo.
5. Saia e entre novamente e confirme que o clã continua salvo.

## Próximas etapas

1. Adicionar uma tela de escolha com janela modal no cliente.
2. Criar atributos de chakra e vitalidade.
3. Aplicar bônus reais de cada clã com limites de balanceamento.
4. Implementar habilidades e requisitos por nível/missão.
5. Criar sistema administrativo seguro para corrigir escolhas durante testes.

## Limitações conhecidas

- A talkaction é uma primeira interface funcional, não a tela gráfica final.
- Os 11 personagens jogáveis e seus sprites ainda não foram integrados.
- A escolha de personagem e a escolha de clã ainda não estão ligadas à criação de personagem do cliente.
