# Contrato do gateway web DARKBLOOD

## Objetivo e estado

Este documento define o contrato entre o cliente de navegador e um futuro gateway. **Não existe gateway implementado ainda** e o cliente atual continua offline. O contrato evita que o navegador seja tratado como autoridade do jogo.

Arquitetura prevista:

`Navegador HTTPS/WSS → Gateway autenticado → adaptador TFS → TFS 1.6`

O gateway traduz mensagens WebSocket para operações validadas pelo servidor. Ele não deve acessar o banco MariaDB diretamente para aplicar combate, conceder itens ou alterar posição. O TFS continua sendo a autoridade de personagens, mapa, criaturas, combate, experiência e inventário.

## Ciclo de sessão

1. `POST /v1/auth/login` recebe credenciais por HTTPS e retorna um token de sessão curto.
2. `GET /v1/characters` lista somente personagens pertencentes à conta autenticada.
3. `POST /v1/characters` cria personagem com nome e vocação permitidos pelo servidor.
4. O cliente abre `wss://HOST/v1/game` e envia o token no mecanismo seguro de autenticação do handshake (nunca em query string).
5. O servidor envia `world.snapshot` inicial e depois eventos incrementais.
6. Ao desconectar, a sessão expira e o servidor encerra a associação do personagem.

Não enviar senha por WebSocket, URL, logs ou mensagens de erro.

## Envelope de mensagens

Todas as mensagens são objetos JSON com `type`, `requestId` opcional e `payload`. O gateway rejeita tipos desconhecidos, payloads grandes, campos extras perigosos e mensagens fora do limite de frequência.

### Cliente → gateway

- `player.move`: direção relativa permitida (`north`, `south`, `east`, `west`). O servidor valida colisão, velocidade e posição.
- `combat.attack`: identificador do alvo visível. O servidor verifica alcance, linha de visão, cooldown e arma.
- `item.use`: identificador de item e alvo opcional. O servidor verifica posse, cooldown e efeito.
- `session.ping`: mantém a conexão ativa.

O cliente **não** informa dano, HP final, XP, loot, posição absoluta, dinheiro ou resultado de combate.

### Gateway → cliente

- `session.ready`: sessão aceita e identificador público do personagem.
- `world.snapshot`: posição, atributos visíveis, criaturas e itens visíveis ao personagem.
- `world.entity.updated`: atualização de entidade visível.
- `world.entity.removed`: entidade removida da área visível.
- `player.stats.updated`: atributos calculados pelo servidor.
- `combat.result`: resultado já calculado pelo TFS.
- `inventory.updated`: inventário confirmado pelo servidor.
- `server.error`: código estável e mensagem segura, sem stack trace ou dados internos.

## Regras mínimas de segurança

- HTTPS/WSS obrigatório; rejeitar origens não autorizadas.
- Token curto, revogável, vinculado à conta/personagem e validado em toda conexão.
- Limites por IP, conta e sessão; tamanho máximo de mensagem e timeout de inatividade.
- Validar cada campo por allowlist e limitar frequência de movimento/ataque.
- Nunca confiar em coordenadas, dano, cooldown, mana, HP, XP, loot ou inventário enviados pelo cliente.
- Nunca expor credenciais MariaDB, chaves ou segredos no JavaScript do navegador.
- Não registrar senhas, tokens completos ou dados pessoais nos logs.
- Desconexão e reconexão não podem duplicar ações ou recompensas; usar `requestId` para deduplicação quando aplicável.

## Compatibilidade com TFS

O protocolo de rede nativo do OTClient/TFS não é WebSocket. O adaptador precisa ser desenvolvido e testado separadamente; não basta apontar o navegador para a porta do TFS. A primeira implementação deverá provar login e leitura de estado em ambiente de teste antes de habilitar ações de jogo.

## Critérios de aceite da integração

- Login inválido não cria sessão.
- Um usuário não consegue listar ou controlar personagem de outra conta.
- Mensagens inválidas, excessivas ou com tipos desconhecidos são rejeitadas.
- Movimento e combate são confirmados pelo TFS, não simulados pelo navegador.
- Dois clientes conectados observam atualizações consistentes da mesma área.
- Queda do gateway não duplica loot, XP ou consumo de itens.
