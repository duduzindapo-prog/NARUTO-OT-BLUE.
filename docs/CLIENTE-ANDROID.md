# Cliente Android

## Candidato técnico

O candidato inicial é `opentibiabr/otclient`:
- O projeto declara compatibilidade com TFS 1.6 no protocolo 13.10.
- O repositório inclui trabalho de suporte mobile.
- A documentação de compilação Android atualmente descreve um processo com Android Studio e dependências locais; portanto, ainda não temos um APK pronto e validado para este projeto.

## Compilação automatizada

Foi adicionado o workflow manual `.github/workflows/compilar-cliente-android.yml`. No GitHub, abra **Actions → Compilar cliente Android → Run workflow**. Ele tenta compilar o projeto oficial usando o `Dockerfile.android` do próprio OTClient e publica o APK como artefato por 7 dias. A compilação ainda precisa terminar com sucesso e o APK precisa ser instalado e testado no aparelho.

## Plano de validação

1. Preparar uma compilação Android reproduzível em CI, se todas as dependências puderem ser obtidas de fontes oficiais.
2. Gerar um APK de teste.
3. Instalar e testar em um aparelho Android.
4. Configurar o endereço do nosso servidor somente depois que a hospedagem estiver pronta.
5. Testar login, lista de personagens, mapa, controles de toque e outfits.

Não distribuir APKs de fontes desconhecidas. Não considerar o cliente compatível até concluir o teste real com nosso servidor.

Referências:
- https://github.com/opentibiabr/otclient
- https://github.com/opentibiabr/otclient/blob/main/docs/building/android.md


## Revisão fixada

O workflow fixa o OTClient na revisão `0ddb025a37749a23ac635169f8651d74ad289e68` para evitar que uma mudança na branch principal altere silenciosamente a compilação. A revisão ainda precisa gerar um APK e passar por teste em aparelho.

## Dependência FreeType

O workflow prepara em cache o arquivo FreeType `VER-2-13-3`, que é a versão declarada pelo portfile do OTClient na revisão fixada. O download usa a origem oficial do projeto FreeType no GitHub e tentativas automáticas. Isso substitui uma tentativa anterior que apontava para uma versão/host diferentes do portfile e não garantia o arquivo esperado pelo vcpkg.

## Download reproduzível do código

O workflow inicializa o repositório OTClient e busca diretamente o SHA fixado, em vez de clonar apenas a ponta da branch e depois tentar fazer checkout de um commit que pode não estar no clone raso. Isso evita falha de checkout por objeto ausente.
