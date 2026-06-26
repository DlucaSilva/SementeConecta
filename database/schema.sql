CREATE TABLE usuario (
  id_usuario SERIAL PRIMARY KEY,
  nome VARCHAR(120) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE,
  senha_hash VARCHAR(255) NOT NULL,
  perfil VARCHAR(20) NOT NULL DEFAULT 'voluntario',
  ativo BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE doador (
  id_doador SERIAL PRIMARY KEY,
  nome VARCHAR(120) NOT NULL,
  tipo VARCHAR(30) NOT NULL,
  cpf_cnpj VARCHAR(18) UNIQUE,
  telefone VARCHAR(20),
  email VARCHAR(150),
  endereco VARCHAR(255),
  data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE doacao (
  id_doacao SERIAL PRIMARY KEY,
  id_doador INT NOT NULL REFERENCES doador(id_doador),
  id_usuario INT NOT NULL REFERENCES usuario(id_usuario),
  data_doacao DATE NOT NULL,
  tipo VARCHAR(30) NOT NULL,
  descricao VARCHAR(255),
  quantidade DECIMAL(10,2) DEFAULT 1,
  valor_estimado DECIMAL(10,2) DEFAULT 0,
  status VARCHAR(30) DEFAULT 'recebida'
);

CREATE TABLE beneficiario (
  id_beneficiario SERIAL PRIMARY KEY,
  nome VARCHAR(120) NOT NULL,
  documento VARCHAR(18) UNIQUE,
  telefone VARCHAR(20),
  bairro VARCHAR(80) NOT NULL,
  situacao VARCHAR(120)
);

CREATE TABLE entrega (
  id_entrega SERIAL PRIMARY KEY,
  id_beneficiario INT NOT NULL REFERENCES beneficiario(id_beneficiario),
  id_usuario INT NOT NULL REFERENCES usuario(id_usuario),
  data_entrega DATE NOT NULL,
  observacao VARCHAR(255),
  status VARCHAR(30) DEFAULT 'planejada'
);

CREATE TABLE item_entrega (
  id_entrega INT NOT NULL REFERENCES entrega(id_entrega),
  id_doacao INT NOT NULL REFERENCES doacao(id_doacao),
  quantidade_utilizada DECIMAL(10,2) NOT NULL,
  observacao VARCHAR(255),
  PRIMARY KEY (id_entrega, id_doacao)
);
