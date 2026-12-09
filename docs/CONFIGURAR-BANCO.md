# Preparar banco de dados

O servidor TFS 1.6 usa MySQL/MariaDB para contas, personagens e progresso.

## O que será necessário na hospedagem
- Um serviço MariaDB ou MySQL compatível.
- Um banco vazio, por exemplo `naruto_ot`.
- Um usuário próprio para esse banco, com permissões sobre ele.
- Os dados de conexão fornecidos pelo painel da hospedagem.

## Inicialização
1. Baixe o artefato `naruto-ot-blue-servidor-linux` da execução concluída do workflow.
2. Extraia o arquivo `naruto-ot-blue-servidor-linux.tar.gz`.
3. Importe o arquivo `schema.sql` no banco vazio. Ele cria as tabelas padrão do TFS.
4. Configure no painel da hospedagem as variáveis `MYSQL_HOST`, `MYSQL_USER`, `MYSQL_PASSWORD`, `MYSQL_DATABASE` e, se necessário, `MYSQL_PORT` e `MYSQL_SOCK`.
5. Use `.env.example` apenas como modelo. Não coloque senhas reais no GitHub.
6. Só inicie o executável quando o banco estiver acessível e o arquivo `config.lua` estiver criado a partir de `config.lua.dist`.

## Importante
- Não use `127.0.0.1` como host se o banco estiver em outro serviço; use o endereço interno indicado pela hospedagem.
- Não compartilhe senhas, tokens ou dados privados aqui.
- O artefato atual é um binário Linux. Ainda precisamos escolher uma hospedagem Linux compatível, confirmar o cliente Android e testar a conexão antes de considerar o jogo online.
