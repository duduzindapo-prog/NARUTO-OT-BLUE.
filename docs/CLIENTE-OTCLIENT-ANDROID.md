# Cliente Android DARKBLOOD (OTClient)

## Base real do cliente

O cliente Android é o OTClient da OpenTibiaBR, fixado no commit
0ddb025a37749a23ac635169f8651d74ad289e68. Não é uma página web nem um
jogo desenhado em HTML: é um cliente nativo Android com engine C++/OpenGL,
módulos Lua e protocolo de Open Tibia.

## Personalização aplicada no build

- Nome exibido no Android: DARKBLOOD.
- Application ID: com.darkblood.otclient.
- ABI de compilação: arm64-v8a, para reduzir tempo e tamanho do APK de teste
destinado aos aparelhos Android ARM64.
- O namespace Kotlin permanece com.github.otclient para preservar os
imports e a classe ViewBinding do projeto upstream.
- A origem e o commit do OTClient permanecem fixados no workflow.

## Compatibilidade e limites

O cliente upstream declara suporte a vários protocolos OT, mas a compatibilidade
exata depende das flags e da versão de protocolo selecionada no servidor. O
servidor DARKBLOOD atual usa TFS 1.6; não considerar a conexão validada até
confirmar login, seleção de personagem, mapa, movimento e combate com o APK.

## Como validar o APK

1. O GitHub Actions deve concluir a etapa Compilar APK Android.
2. O workflow deve publicar o artefato darkblood-cliente-android.
3. Instalar em Android ARM64 e confirmar que o aplicativo abre.
4. Configurar o endereço do servidor de teste no cliente.
5. Validar login e entrada no mapa com o TFS em execução.

Até a conclusão desses testes, este é um build candidato do cliente, não um
APK pronto ou uma conexão multiplayer funcional.
