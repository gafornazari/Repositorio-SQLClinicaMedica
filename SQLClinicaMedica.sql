CREATE DATABASE ClinicaMedica
GO

USE ClinicaMedica
GO

CREATE TABLE Pacientes (
	idPaciente INT NOT NULL PRIMARY KEY IDENTITY(1,1),
	Nome VARCHAR(50) NOT NULL,
	Sobrenome VARCHAR(50) NOT NULL,
	CPF NUMERIC NOT NULL UNIQUE,
	DataNascimento DATE NOT NULL,
	idEndereco INT,
);

-- alterar campo de idpaciente para unique
CREATE TABLE PacientesParticulares(
	id INT NOT NULL PRIMARY KEY IDENTITY(1,1),
	idPaciente INT NOT NULL,
	ValorConsulta DECIMAL NOT NULL
);

ALTER TABLE PacientesParticulares
ADD CONSTRAINT constraint_idpaciente_unique UNIQUE (idPaciente);

CREATE TABLE PacientesConveniados(
	id INT NOT NULL PRIMARY KEY IDENTITY(1,1),
	idConvenio INT NOT NULL,
	idPaciente INT NOT NULL,
	NumCarteirinha NUMERIC NOT NULL UNIQUE,
	ValidadeConvenio DATE NOT NULL,
	idTipoPlano INT NOT NULL
);

CREATE TABLE Convenios(
	idConvenio INT NOT NULL PRIMARY KEY IDENTITY(1,1),
	NomeConvenio VARCHAR(20) NOT NULL,
	SiteConvenio VARCHAR(20),
	CNPJ NUMERIC NOT NULL UNIQUE
);

CREATE TABLE Medicos(
	idMedico INT NOT NULL PRIMARY KEY IDENTITY(1,1),
	CRM VARCHAR(9) NOT NULL UNIQUE,
	Nome VARCHAR(50) NOT NULL,
	Sobrenome VARCHAR(50) NOT NULL,
	DataContratacao DATE NOT NULL
);

CREATE TABLE TelefonesConvenios(
	id INT NOT NULL PRIMARY KEY IDENTITY(1,1),
	CodPais INT NOT NULL,
	CodArea INT NOT NULL,
	Numero NUMERIC NOT NULL,
	idConvenio INT NOT NULL
);

CREATE TABLE TiposPlanos (
	id INT NOT NULL PRIMARY KEY IDENTITY(1,1),
	TipoPlano VARCHAR(20) NOT NULL UNIQUE
);

CREATE TABLE Enderecos(
	id INT NOT NULL PRIMARY KEY IDENTITY(1,1),
	Logradouro NVARCHAR(20) NOT NULL,
	Numero NUMERIC,
	Complemento VARCHAR(10),
	Bairro VARCHAR(50) NOT NULL,
	Cidade VARCHAR(20) NOT NULL,
	CEP NUMERIC NOT NULL
);

CREATE TABLE Emails(
	id INT NOT NULL PRIMARY KEY IDENTITY(1,1),
	Email VARCHAR(30) NOT NULL,
	idPaciente INT NOT NULL
);

CREATE TABLE TelefonesMedicos(
	id INT NOT NULL PRIMARY KEY IDENTITY(1,1),
	CodPais INT NOT NULL,
	CodArea INT NOT NULL,
	Numero NUMERIC NOT NULL,
	idMedico INT NOT NULL
);

CREATE TABLE Consultas(
	idConsulta INT NOT NULL PRIMARY KEY IDENTITY(1,1),
	DataHora DATETIME NOT NULL,
	TipoConsulta INT NOT NULL,
	idStatusConsulta INT NOT NULL,
	Observacoes VARCHAR(255),
	Diagnostico VARCHAR(255) NOT NULL,
	idPaciente INT NOT NULL,
	idmEDICO INT NOT NULL
);

CREATE TABLE TiposConsultas(
	id INT NOT NULL PRIMARY KEY IDENTITY(1,1),
	TipoConsulta VARCHAR(30) NOT NULL,
	ValorConsulta DECIMAL NOT NULL
);

CREATE TABLE StatusConsultas(
	id INT NOT NULL PRIMARY KEY IDENTITY(1,1),
	StatusConsulta VARCHAR(10) NOT NULL UNIQUE
);

CREATE TABLE TelefonesPacientes(
	id INT NOT NULL PRIMARY KEY IDENTITY(1,1),
	CodPais INT NOT NULL,
	CodArea INT NOT NULL,
	Numero NUMERIC NOT NULL,
	idPaciente INT NOT NULL
);

CREATE TABLE EspecialidadesMedicas(
	idEspecialidade INT NOT NULL PRIMARY KEY IDENTITY(1,1),
	NomeEspecialidade VARCHAR(20) NOT NULL UNIQUE,
	Descricao NVARCHAR(255)
);

CREATE TABLE MedicosEspecialidade(
	id INT NOT NULL PRIMARY KEY IDENTITY(1,1),
	idMedico INT NOT NULL,
	idEspecialidade INT NOT NULL
);

ALTER TABLE PacientesParticulares
ADD FOREIGN KEY (idPaciente) REFERENCES Pacientes(idPaciente);

ALTER TABLE PacientesConveniados
ADD FOREIGN KEY (idPaciente) REFERENCES Pacientes(idPaciente);

ALTER TABLE Pacientes
ADD FOREIGN KEY (idEndereco) REFERENCES Enderecos(id);

ALTER TABLE Emails 
ADD FOREIGN KEY (idPaciente) REFERENCES Pacientes(idPaciente);

ALTER TABLE TelefonesPacientes 
ADD FOREIGN KEY (idPaciente) REFERENCES Pacientes(idPaciente);

ALTER TABLE Consultas
ADD FOREIGN KEY (idPaciente) REFERENCES Pacientes(idPaciente),
FOREIGN KEY (idMedico) REFERENCES Medicos(idMedico),
FOREIGN KEY (idStatusConsulta) REFERENCES StatusConsultas(id),
FOREIGN KEY (TipoConsulta) REFERENCES TiposConsultas(id);

ALTER TABLE PacientesConveniados
ADD FOREIGN KEY (idConvenio) REFERENCES Convenios(idConvenio);

ALTER TABLE TelefonesConvenios
ADD FOREIGN KEY (idConvenio) REFERENCES Convenios(idConvenio);

ALTER TABLE PacientesConveniados
ADD FOREIGN KEY (idTipoPlano) REFERENCES TiposPlanos(id);

ALTER TABLE TelefonesMedicos
ADD FOREIGN KEY (idMedico) REFERENCES Medicos(idMedico);

ALTER TABLE MedicosEspecialidade
ADD FOREIGN KEY (idMedico) REFERENCES Medicos(idMedico),
FOREIGN KEY (idEspecialidade) REFERENCES EspecialidadesMedicas(idEspecialidade);




