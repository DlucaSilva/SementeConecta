# SementeConecta - Sistema de Gestão de Doações

## Sobre o projeto

O **SementeConecta** é um sistema web proposto para o **Instituto Semente do Bem**, uma ONG fictícia localizada em São Bernardo do Campo, SP, dedicada à arrecadação de alimentos, roupas, itens de higiene e contribuições financeiras para famílias em situação de vulnerabilidade.

O objetivo do sistema é centralizar o cadastro de doadores, o registro de doações, o acompanhamento de beneficiários/entregas e a geração de relatórios para prestação de contas.

## Estrutura do repositório

```text
.
├── backend/      # API REST, autenticação e regras de negócio
├── database/     # Scripts SQL, modelo de dados e migrations
├── docs/         # Documento de Visão e demais materiais acadêmicos
├── frontend/     # Interface web responsiva
├── .env.example  # Exemplo de variáveis de ambiente
├── .gitignore    # Arquivos ignorados pelo Git
└── README.md     # Documentação inicial do projeto
```

## Requisitos previstos

- Node.js 20 ou superior
- npm 10 ou superior
- PostgreSQL 15 ou superior
- Git

## Instalação e execução local

### 1. Clonar o repositório

```bash
git clone https://github.com/SEU-USUARIO/sementeconecta.git
cd sementeconecta
```

### 2. Configurar variáveis de ambiente

```bash
cp .env.example .env
```

Edite o arquivo `.env` com os dados do seu ambiente local.

### 3. Backend

```bash
cd backend
npm install
npm run dev
```

A API deverá ficar disponível em `http://localhost:3000`.

### 4. Frontend

```bash
cd ../frontend
npm install
npm run dev
```

A interface deverá ficar disponível em `http://localhost:5173`.

### 5. Banco de dados

Crie um banco PostgreSQL local e execute o script inicial:

```bash
psql -U postgres -d sementeconecta -f database/schema.sql
```

## Documento de Visão

O Documento de Visão do projeto está disponível em:

```text
docs/Documento_de_Visao_ONG_Semente_do_Bem.pdf
```

## Status

Projeto acadêmico em fase de documentação e preparação do repositório para implementação futura.
