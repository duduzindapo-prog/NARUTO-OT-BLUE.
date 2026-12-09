# Cliente Web DARKBLOOD

## Objetivo

Gerar uma versão de navegador do cliente real OTClient, usando a mesma revisão do
OTClient utilizada no APK Android. Não é um jogo HTML refeito: o motor C++ do
OTClient é compilado para WebAssembly/WebGL.

## Build

O workflow `.github/workflows/compilar-cliente-web.yml`:
1. baixa a revisão fixa `0ddb025a37749a23ac635169f8651d74ad289e68`;
2. aplica o título DARKBLOOD ao shell do navegador;
3. compila o alvo `web-artifacts` do `Dockerfile.browser`;
4. publica os arquivos HTML, JavaScript, WASM e dados como artefato
   `darkblood-cliente-web`.

## O que ainda precisa acontecer antes de jogar

- O artefato precisa compilar e abrir em um navegador real.
- O cliente precisa receber os módulos Lua, arquivos de configuração e assets
  compatíveis/licenciados do DARKBLOOD. O executável WebAssembly sozinho não
  contém o conteúdo visual completo do jogo.
- O servidor TFS 1.6 precisa estar publicado e acessível.
- O cliente web release exige HTTPS/WSS. O protocolo de jogo TCP do TFS precisa
  ser disponibilizado por um endpoint WebSocket seguro, por exemplo usando
  Websockify/TLS ou uma ponte compatível.
- O login e a seleção de personagem precisam apontar para esse endpoint.
- Só depois disso o cliente poderá ser publicado na Vercel e testado de ponta
  a ponta. A Vercel hospeda os arquivos estáticos; não mantém o processo TFS
  nem a ponte WebSocket persistente.

## Compatibilidade

A revisão fixada do OTClient declara suporte a TFS 1.6 / protocolo 13.10.
Isso é compatibilidade declarada pelo cliente, não prova de que a conexão
DARKBLOOD já funciona. Login, mapa, movimento, combate e assets ainda precisam
ser verificados em runtime.

## Segurança e licenças

Usar apenas assets próprios ou com licença que permita redistribuição. Não
incluir credenciais, senhas, tokens ou chaves privadas no repositório.
