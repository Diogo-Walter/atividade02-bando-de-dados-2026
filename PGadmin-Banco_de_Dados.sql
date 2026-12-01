CREATE TABLE tutor (
	id_tutor SERIAL PRIMARY KEY,
	nome VARCHAR(100) NOT NULL,
	email VARCHAR(100) NOT NULL,
	telefone INT
);

CREATE TABLE animais (
	id_animais SERIAL PRIMARY KEY,
	nome VARCHAR(100) NOT NULL,
	id_tutor INT NOT NULL UNIQUE
		REFERENCES tutor(id_tutor),
	id_ficha_medica INT NOT NULL UNIQUE
		REFERENCES ficha_medica(id_ficha_medica)
);

CREATE TABLE consultas (
	id_consultas SERIAL PRIMARY KEY,
	data_consulta DATE,
	nome_tutor VARCHAR(100) NOT NULL
);

CREATE TABLE ficha_medica (
	id_ficha_medica SERIAL PRIMARY KEY,
	raça VARCHAR(100) NOT NULL,
	sintomas VARCHAR(100) NOT NULL
);

CREATE TABLE procedimentos (
	id_procedimentos SERIAL PRIMARY KEY,
	data_inicio DATE NOT NULL,
	data_final DATE NOT NULL,
	qual_precedimento VARCHAR(100) NOT NULL
);

CREATE TABLE consultas_procedimentos (
	id_consultas_procedimentos SERIAL PRIMARY KEY,
	id_consultas INT NOT NULL REFERENCES consultas(id_consultas),
	id_procedimentos INT NOT NULL REFERENCES procedimentos(id_procedimentos)
);