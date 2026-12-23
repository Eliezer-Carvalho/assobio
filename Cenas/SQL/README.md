<h3> Criar uma tabela </h3>

```sql
CREATE TABLE Utilizadores (
	ID UUID PRIMARY KEY DEFAULT gen_random_uuid(),
	NOME VARCHAR (100) NOT NULL UNIQUE,
	PASSWORD_HASH VARCHAR (50) NOT NULL,	
	CRIADO_EM TIMESTAMP DEFAULT NOW ()
);
```

<h3> Criar uma tabela com relações </h3>

```sql
CREATE TABLE Utilizadores (
	ID UUID PRIMARY KEY DEFAULT gen_random_uuid(),
	NOME VARCHAR (100) NOT NULL UNIQUE,
	PASSWORD_HASH VARCHAR (50) NOT NULL,	
	CRIADO_EM TIMESTAMP DEFAULT NOW ()
);


CREATE TABLE Auditorias (
	ID UUID PRIMARY KEY DEFAULT gen_random_uuid(),
	NOME VARCHAR (100) NOT NULL,
	DESCRIPTION VARCHAR (500),
	ESTADO VARCHAR (20) NOT NULL,
	CRIADO_EM TIMESTAMP DEFAULT NOW(),
	USER_ID UUID NOT NULL,

	CONSTRAINT FK_User_ID
		FOREIGN KEY (USER_ID)
		REFERENCES utilizadores (id)
);
```

<h3> Inserir dados </h3>

```sql
INSERT INTO linhas (nome)
VALUES 
	('Linha do Norte'),
	('Linha do Sul'),
	('Linha do Algarve'),
	('Linha do Alentejo');
```

<h3> Adicionar uma coluna </h3>

```sql
ALTER TABLE quadros
ADD COLUMN corrente VARCHAR (10) NOT NULL 
```

<h3> Remover uma coluna </h3>

```sql
ALTER TABLE quadros
DROP COLUMN corrente;
```

<h3> Ver tudo </h3>

```sql
SELECT * FROM salas
```

<h3> Ver uma linha </h3>

```sql
SELECT *
FROM salas
WHERE local_id = 1;
```

<h3> Eliminar uma tabela </h3>

```sql
DROP TABLE nome;
```