# Gerenciador de Estoque

Sistema desktop de gerenciamento de estoque desenvolvido em Delphi, utilizando Object Pascal e PostgreSQL.

## Sobre o projeto

O objetivo deste projeto é desenvolver uma aplicação desktop de 32 bits para gerenciamento de produtos e movimentações de estoque, aplicando conceitos de programação orientada a objetos, banco de dados relacional e desenvolvimento com Delphi.

O projeto também tem como propósito consolidar conhecimentos em desenvolvimento Delphi e servir como portfólio profissional.

## Tecnologias utilizadas

- Delphi 13 Community Edition
- Object Pascal
- PostgreSQL
- FireDAC
- VCL (Visual Component Library)
- Git e GitHub

## Funcionalidades

- [x] Estrutura inicial da aplicação
- [x] Navegação entre telas
- [x] Cadastro de produtos
- [x] Consultas SQL utilizando TFDQuery
- [x] Limpeza dos campos dos formulários
- [x] Exibição dos produtos em grade (TDBGrid)
- [x] Edição de produtos
- [x] Exclusão de produtos
- [ ] Registro de movimentações de estoque (entrada e saída)
- [ ] Consulta do histórico de movimentações
- [ ] Relatórios

## Demonstração do Sistema

### Menu Principal
![Menu Principal](Imagens/MenuPrincipal.png)

### Cadastro de Produtos
![Cadastro de Produtos](Imagens/CadastroProdutos.png)

### Movimentações de Estoque
![Movimentações](Imagens/Movimentacoes.png)

## Como executar o projeto

### 1. Pré-requisitos

- Delphi 13 Community Edition
- PostgreSQL
- Biblioteca cliente do PostgreSQL (`libpq.dll`) compatível com a arquitetura Win32 (x86).

### 2. Configuração do banco de dados

Após instalar o PostgreSQL, siga os passos:

1. Abra o pgAdmin.
2. Conecte-se ao servidor PostgreSQL.
3. Abra o arquivo `database/criar_banco.sql` e execute o script para criar o banco de dados `gerenciador_estoque`.
4. Conecte-se ao banco de dados `gerenciador_estoque`.
5. Abra o arquivo `database/estrutura.sql` e execute o script para criar a estrutura das tabelas.

### 3. Configuração da conexão

Configure a conexão com o PostgreSQL no Delphi utilizando o FireDAC (`TFDConnection`).

Informe os dados de conexão do seu ambiente:

- Servidor: `localhost`
- Porta: `5432`
- Banco de dados: `gerenciador_estoque`
- Usuário: seu usuário PostgreSQL
- Senha: sua senha PostgreSQL

### 4. Executando a aplicação

Após configurar o banco de dados e a conexão, abra o projeto no Delphi e execute a aplicação.

## Autor

Caio Sousa

Desenvolvido como projeto de estudo e portfólio, com foco no aprimoramento de conhecimentos em desenvolvimento Delphi.

© 2026 Caio Sousa. Todos os direitos reservados.