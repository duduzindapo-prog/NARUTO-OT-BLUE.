# Cliente Web DARKBLOOD

## Estado

Primeiro protótipo de interface 2D top-down, responsivo para Android e desktop. Abre diretamente em `web-client/index.html`.

Inclui criação local de personagem, cenário demonstrativo, seleção de alvo por toque, barras de vida dos monstros, combate com contra-ataque, poções limitadas e retorno à vila após derrota.

## Limite importante

Esta versão ainda é um protótipo frontend isolado: movimento, monstros, combate e experiência são simulados no navegador. Ela **não** autentica jogadores, não persiste personagens e não está conectada ao TFS. Não apresentar como multiplayer ou gameplay online.

## Próxima integração

1. Criar um gateway de sessão/API entre o navegador e o servidor TFS.
2. Definir autenticação e seleção de personagem/vocação.
3. Sincronizar mapa, posição, criaturas, combate, experiência e inventário.
4. Validar segurança no servidor; o navegador nunca decide dano, loot ou XP.
5. Implantar HTTPS/WSS e testar no Android.\n\n## Sistemas locais adicionados\n\nO protótipo agora permite tocar em um monstro para selecioná-lo, ver sua vida, atacar quando estiver adjacente, receber contra-ataques e usar até três poções de cura. A derrota reinicia a posição e a vida do personagem. Esses valores continuam apenas no navegador e são reiniciados ao recarregar a página; ainda não são regras oficiais do servidor.

O protocolo nativo do OTClient/TFS não é uma API WebSocket. A ponte precisa ser implementada e validada separadamente antes de prometer conexão online.

## Execução local

Abra `web-client/index.html` em um navegador moderno. Para desenvolvimento, qualquer servidor estático pode servir a pasta.
