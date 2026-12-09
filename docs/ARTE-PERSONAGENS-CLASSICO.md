# Pipeline de sprites e compatibilidade de assets

## Decisão técnica atual

O cliente candidato é OTClient OpenTibiaBR e o servidor usa TFS 1.6 com protocolo 13.10. Ainda não foi concluída uma compilação Android funcional nem um teste de login. Portanto, não vamos inventar IDs de outfits, dimensões de frames ou formato de importação antes de confirmar a revisão e o carregador de assets do cliente que realmente será distribuído.

O OTClient possui fluxos distintos de assets conforme a versão do cliente. A documentação upstream de instalação automática descreve, por exemplo, assets modernos em `data/things/<version>/`; isso não prova que esse seja o formato aplicável ao nosso alvo 13.10.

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
- [ ] Formato de assets 13.10 confirmado no código do cliente.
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
- [ ] Assets reais do cliente 13.10 inspecionados e backupados.
- [ ] Um outfit de teste importado e validado no Android.
- [ ] Onze outfits finais registrados e testados.

## Referências técnicas

- Guia OTSP e protocolo 10.41: https://github.com/peonso/opentibia_sprite_pack/blob/master/GUIDE.md
- Licença e créditos OTSP: https://github.com/peonso/opentibia_sprite_pack
- Spritework e formatos 7.10–10.99 / 11+: https://spritework.otservers.online/spritework
- OTClient OpenTibiaBR: https://github.com/opentibiabr/otclient
- Guia upstream de assets: https://github.com/opentibiabr/otclient/blob/main/docs/client-assets-auto-install.md
- Guia Android do projeto: https://github.com/opentibiabr/otclient/blob/main/docs/building/android.md
