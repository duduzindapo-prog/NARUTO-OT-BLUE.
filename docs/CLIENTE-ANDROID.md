# Cliente Android

## Candidato técnico

O candidato inicial é `opentibiabr/otclient`:
- O projeto declara compatibilidade com TFS 1.6 no protocolo 13.10.
- O repositório inclui trabalho de suporte mobile.
- A documentação de compilação Android atualmente descreve um processo com Android Studio e dependências locais; portanto, ainda não temos um APK pronto e validado para este projeto.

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
