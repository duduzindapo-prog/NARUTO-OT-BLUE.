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

## Fontes externas de sprites já localizadas

Encontramos uma base comunitária de sprites OpenTibia que pode poupar trabalho na parte de cenário, criaturas genéricas e referências de estilo:

- OpenTibia Sprite Pack: https://github.com/peonso/opentibia_sprite_pack
- Licença declarada pelo repositório: Creative Commons Attribution 4.0 (CC BY 4.0).
- O pacote contém pastas separadas para client_files, server_files, sprite_sheets e sprites_by_author.
- Os autores devem ser conferidos em AUTHORS.md e os créditos preservados antes de integrar qualquer arquivo.

Importante: esse pacote é de assets comunitários genéricos; não confirmei nele um conjunto completo dos 11 personagens de Naruto. Não vamos renomear sprites aleatórios como Naruto/Sasuke. Primeiro vamos selecionar um outfit-base realmente compatível com o nosso cliente, conferir a autoria e licença do arquivo específico, e testar a importação no protocolo 13.10.

Ferramenta útil para inspecionar e editar assets OpenTibia no navegador: https://spritework.otservers.online/spritework. Ela anuncia suporte a assets OTClient, mas ainda precisamos validar a compatibilidade com a revisão exata usada pelo projeto.

## Referências

- OTClient OpenTibiaBR: https://github.com/opentibiabr/otclient
- Guia upstream de assets: https://github.com/opentibiabr/otclient/blob/main/docs/client-assets-auto-install.md
- Guia Android do projeto: https://github.com/opentibiabr/otclient/blob/main/docs/building/android.md
