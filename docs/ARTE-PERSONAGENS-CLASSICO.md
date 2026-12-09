# Pipeline de sprites e compatibilidade de assets

## Decisão técnica atual

O cliente candidato é OTClient OpenTibiaBR na revisão fixada `0ddb025a37749a23ac635169f8651d74ad289e68`; o servidor usa TFS 1.6 com protocolo 13.10. O README dessa revisão lista explicitamente TFS 1.6 (13.10) como compatível. A documentação de assets da mesma revisão define o fluxo moderno para versões >= 12.81 e instala os arquivos em `data/things/<version>/`. A compilação Android e o login ainda não foram validados, mas agora temos uma base técnica concreta para preparar os assets sem misturar formatos antigos.

## Pipeline obrigatório

1. Fixar uma revisão do OTClient para que as builds sejam reproduzíveis.
2. Confirmar no código dessa revisão como o cliente seleciona e carrega os assets para o protocolo 13.10.
3. Identificar o formato de sprites e a ferramenta de importação compatível com essa versão.
4. Criar um personagem de teste com quatro direções e animação de caminhada no formato-fonte correto.
5. Importar o personagem no cliente e validar no Android.
6. Registrar o outfit correspondente no servidor, sem IDs provisórios.
7. Só então produzir e integrar os outros dez personagens.

## Regras de arte

- A arte-fonte deve ter fundo transparente.
- Manter a mesma escala, âncora dos pés, contorno e paleta em todos os personagens.
- As quatro direções devem manter os mesmos acessórios e detalhes.
- Não usar imagens de referência, montagens ou spritesheets de apresentação diretamente como assets do jogo.
- Akamaru e clones são entidades visuais separadas, não partes do outfit do Kiba/Naruto.

## Estado

- [x] Catálogo conceitual dos 11 personagens.
- [x] Direção visual inicial de Naruto, Sasuke e Sakura.
- [ ] Revisão do cliente Android compilada e testada.
- [x] Formato moderno de assets confirmado na documentação da revisão fixada: `data/things/1310/`.
- [ ] Personagem técnico de teste importado e exibido no jogo.
- [ ] Onze outfits finais registrados e testados.

## Fontes externas de sprites já verificadas

### OpenTibia Sprite Pack (não integrar diretamente)

- Repositório: https://github.com/peonso/opentibia_sprite_pack
- Licença declarada: Creative Commons Attribution 4.0 (CC BY 4.0); preservar os créditos de AUTHORS.md.
- O guia do próprio pacote informa que o protocolo padrão é **10.41**, que usa IDs próprios e exige alterações no engine, nos dados e no cliente.
- Conclusão: **não é compatível diretamente com nosso TFS 1.6 / protocolo 13.10**. Não copiar `.dat`, `.spr`, IDs de outfit, efeitos ou itens desse pacote para o projeto. Só poderia servir como referência visual ou após um projeto separado de conversão e validação, que não é prioridade agora.

### Spritework (candidato para edição dos assets corretos)

- Editor: https://spritework.otservers.online/spritework
- O site declara suporte a clientes 7.10–10.99 via `.dat/.spr` e a clientes 11+ via pasta de assets/appearances/spritesheets.
- Também declara suporte a opções estendidas do OTClient e leitura local no navegador.
- Como nosso alvo é 13.10, o caminho a investigar é o formato moderno de assets (11+), não importar o pacote antigo OTSP.
- Ainda falta abrir uma cópia real dos assets da revisão escolhida do OTClient e confirmar que o editor preserva exatamente os arquivos e recursos exigidos pelo nosso cliente. Não salvar nem substituir assets originais antes desse teste.


### Ferramentas para trabalhar com assets 13.10 no celular

- **Tibia MultiTool Editor (Android):** https://github.com/whitecrixu/TibiaAssetEditor
- O README informa que a versão Android abre clientes 11+ pela pasta de assets, permite visualizar outfits em quatro direções, alternar idle/walk e exportar imagens/frames. Também identifica o cliente 13.10.
- Atenção: o próprio autor marca o app Android como **em teste**. Vamos usar primeiro para inspeção/exportação em cópias, nunca para editar os arquivos principais sem backup.
- **Spritework (navegador):** https://spritework.otservers.online/spritework
- O Spritework declara suporte aos assets 11+ e ao formato do OTClient; permite importar uma imagem PNG como outfit e salvar os arquivos alterados. É a segunda opção para edição no navegador.
- **ObjectBuilder:** https://github.com/punkice3407/ObjectBuilder
- Declara suporte até 13.10, mas é uma ferramenta desktop Windows; não é a primeira escolha para nosso fluxo somente pelo Android.

### Fluxo visual escolhido

1. Obter assets legítimos do cliente 13.10 e manter uma cópia intacta.
2. Abrir a cópia no Tibia MultiTool Editor Android para inspecionar outfits existentes e exportar imagens de referência.
3. Selecionar um outfit-base com licença/origem clara ou criar um sprite original compatível.
4. Preparar Naruto como primeiro teste, com quatro direções e animações necessárias.
5. Aplicar e validar no cliente OTClient; só então repetir para os outros dez.

### Regras para selecionar arte

1. Preferir sprites/outfits com licença explícita e créditos identificáveis.
2. Registrar origem, autor, licença e arquivo exato antes de copiar qualquer asset.
3. Não usar um sprite genérico e rotulá-lo como personagem de Naruto.
4. Confirmar quatro direções, animações, escala e transparência.
5. Testar primeiro um único outfit no cliente Android; só depois expandir para os outros dez.

## Estado atualizado

- [x] Catálogo conceitual dos 11 personagens.
- [x] Identificada uma fonte comunitária CC BY 4.0.
- [x] Verificada a incompatibilidade direta do pacote OTSP (protocolo padrão 10.41).
- [x] Identificado editor que declara suporte a assets modernos 11+.
- [ ] Cliente Android compilado e iniciado com sucesso.
- [ ] Pacote real de assets 13.10 baixado, inspecionado e backupado.
- [ ] Um outfit de teste importado e validado no Android.
- [ ] Onze outfits finais registrados e testados.

## Referências técnicas

- Guia OTSP e protocolo 10.41: https://github.com/peonso/opentibia_sprite_pack/blob/master/GUIDE.md
- Licença e créditos OTSP: https://github.com/peonso/opentibia_sprite_pack
- Spritework e formatos 7.10–10.99 / 11+: https://spritework.otservers.online/spritework
- OTClient OpenTibiaBR na revisão fixada: https://github.com/opentibiabr/otclient/tree/0ddb025a37749a23ac635169f8651d74ad289e68
- README da revisão (compatibilidade TFS 1.6 / 13.10): https://github.com/opentibiabr/otclient/blob/0ddb025a37749a23ac635169f8651d74ad289e68/README.md
- Guia de assets da mesma revisão: https://github.com/opentibiabr/otclient/blob/0ddb025a37749a23ac635169f8651d74ad289e68/docs/client-assets-auto-install.md
- Guia Android do projeto: https://github.com/opentibiabr/otclient/blob/main/docs/building/android.md
