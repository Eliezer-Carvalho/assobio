CREATE TABLE linhas (
	ID UUID PRIMARY KEY DEFAULT gen_random_uuid(),
	linha VARCHAR (100) NOT NULL UNIQUE
);

CREATE TABLE locais (
	ID UUID PRIMARY KEY DEFAULT gen_random_uuid(),
	local VARCHAR (100) NOT NULL UNIQUE,
	linha_id UUID NOT NULL,

	CONSTRAINT fk_linha_id
		FOREIGN KEY (linha_id)
		REFERENCES linhas (id)
);

CREATE TABLE salas (
	ID UUID PRIMARY KEY DEFAULT gen_random_uuid (),
	sala VARCHAR (100) NOT NULL UNIQUE,
	local_id UUID NOT NULL,

	CONSTRAINT fk_local_id
		FOREIGN KEY (local_id)
		REFERENCES locais (id)
);


CREATE TABLE quadros (
	ID UUID PRIMARY KEY DEFAULT gen_random_uuid (),
	quadro VARCHAR (100) NOT NULL UNIQUE,
	sala_id UUID NOT NULL,

	CONSTRAINT fk_sala_id
		FOREIGN KEY (sala_id)
		REFERENCES salas (id)
);

CREATE TABLE dispositivos (
	ID UUID PRIMARY KEY DEFAULT gen_random_uuid (),
	dispositivo VARCHAR (100) NOT NULL UNIQUE,
	quadro_id UUID NOT NULL,

	CONSTRAINT fk_quadros_id
		FOREIGN KEY (quadro_id)
		REFERENCES quadros (id)
);







