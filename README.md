# Projeto Estante Literária

### 📝 Descrição

Projeto desenvolvido com o intuito de praticar criação e interação com bancos de dados utilizando do `MySQL`. Simulando dados de vendas e cadastros de funcionários para organização intetrna sobre a situação do saldo de cada um.

### 🔄 Diagrama Geral

![Diagrama Geral](docs/diagrama_geral.png)

### 👀 Demonstração

#### Status do Saldo

Uma breve demonstração do resultado do banco de dados que demonstra o status do saldo de cada funcionário, considerando as vendas apenas do mês de Agosto.

![Demonstração do banco de status do saldo](docs/exemplo_dados_status_saldo.png)

### 💻 Tecnologias utilizadas

- **MySQL 8.0** (compatível com MariaDB).
- **MySQL Workbench** para modelagem.
- **SQLTools** para versionamneto no `VSCode`.
- **Draw.io** para o diagrama ER.

### 🎯 Objetivos de aprendizado

- Criação e relacionamento de múltiplos bancos de dados.
- Uso de chaves estrangeiras para integração entre bancos.
- Execução de queries que cruzam informações de clientes e vendas.

### 📲 Instalação

1. Certifique-se de que o MySQL está instalado e acessível via terminal.

2. **Banco de funcionários**

```bash
# Criação do banco de dados de funcionários
mysql -u root -p -e "CREATE DATABASE banco_funcionarios;"

# Importação das tabelas e dados
mysql -u root -p banco_funcionarios < banco_funcionarios/create_tables.sql

mysql -u root -p banco_funcionarios < banco_funcionarios/insert_data.sql
```

3. **Banco de vendas**

```bash
# Criação do banco de dados de vendas
mysql -u root -p -e "CREATE DATABASE banco_vendas;"

# Importação das tabelas e dados
mysql -u root -p banco_vendas < banco_vendas/create_tables.sql

mysql -u root -p banco_vendas < banco_vendas/insert_data.sql
```

4. **Banco de status do saldo**

```bash
# Criação do banco de dados de status do saldo
mysql -u root -p -e "CREATE DATABASE banco_status_saldo;"

# Importação das tabelas e dados
mysql -u root -p banco_status_saldo < banco_status_saldo/create_tables.sql
mysql -u root -p banco_status_saldo < banco_status_saldo/insert_data.sql
```
