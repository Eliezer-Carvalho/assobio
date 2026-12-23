/*
INSERT INTO linhas (linha)
VALUES 
	('Linha do Sul'),
	('Linha do Norte'),
	('Linha do Alentejo'),
	('Linha do Algarve');

SELECT * FROM linhas
"418eb160-706b-4f57-bbe4-b87129d0e86a" - Linha do Sul
"50414d87-a245-457b-a78e-6c4def35263d" - Linha do Norte
"aaa095df-05e1-448c-b7d6-4c925559cefd" - Linha do Alentejo
"ae75ee9d-1497-4873-bcb1-7364ac68fd64" - Linha do Algarve
*/



/*
INSERT INTO locais (local, linha_id)
VALUES 
	('Local A', '418eb160-706b-4f57-bbe4-b87129d0e86a'),
	('Local B', '50414d87-a245-457b-a78e-6c4def35263d'),
	('Local C', 'aaa095df-05e1-448c-b7d6-4c925559cefd'),
	('Local D', 'ae75ee9d-1497-4873-bcb1-7364ac68fd64');

SELECT * from locais 
88d632a9-ef80-491e-b774-abcf2db41aa5 - Local A
67114c8c-5b11-40be-9809-87bac9cf693f - Local B
7683afb8-a8a9-4986-9f29-5a7003444e96 - Local C
20823c4d-d576-41dd-81de-f45452c6569d - Local D
*/



/*
INSERT INTO salas (sala, local_id)
VALUES 
	('Sala Energia', '88d632a9-ef80-491e-b774-abcf2db41aa5'),
	('Sala Baterias', '88d632a9-ef80-491e-b774-abcf2db41aa5'),
	('Sala Holofotes', '88d632a9-ef80-491e-b774-abcf2db41aa5'),

	('Sala Energia 4', '7683afb8-a8a9-4986-9f29-5a7003444e96'),
	('Sala Baterias 4', '7683afb8-a8a9-4986-9f29-5a7003444e96'),
	('Sala Holofotes 4', '7683afb8-a8a9-4986-9f29-5a7003444e96'),

	('Sala Energia 67', '67114c8c-5b11-40be-9809-87bac9cf693f'),
	('Sala Baterias 67', '67114c8c-5b11-40be-9809-87bac9cf693f'),
	('Sala Holofotes 67', '67114c8c-5b11-40be-9809-87bac9cf693f'),

	('Sala Energia 3434', '20823c4d-d576-41dd-81de-f45452c6569d'),
	('Sala Baterias 56', '20823c4d-d576-41dd-81de-f45452c6569d'),
	('Sala Holofotes 343', '20823c4d-d576-41dd-81de-f45452c6569d');

SELECT * from salas
af05460c-3a4f-471a-a961-91cede533217 - Sala Energia
bceb31f2-8dfc-4c10-bfce-ec81dda8da0c - Sala Baterias
0bb0cd5e-c069-4ee2-b06a-fa1db7dc0ffe - Sala Holofotes
0c2cfda7-2dcb-4114-aedd-1f2d99d28346 - Sala Energia 4
fa71a2f9-cc45-42e7-bb48-7ba895d5d68b - Sala Baterias 4
f86b2dee-7b7b-46d4-acf5-783680bdee20 - Sala Holofotes 4
eca72bb4-adc8-421f-8844-79b4b03c5cbe - Sala Energia 67
73d46786-4088-47a2-8ffd-675a6259d0bf - Sala Baterias 67
07c94418-4326-4460-843f-52f458654341 - Sala Holofotes 67
ad67eaf3-72fe-4f32-a10c-689e78e505c7 - Sala Energia 3434
5b562084-398e-4583-8e19-35ba510c8985 - Sala Baterias 56
b190267c-2d5d-496a-af09-fc65f2dc53ca - Sala Holofotes 343
*/
	

/*
INSERT INTO quadros (quadro, sala_id)
VALUES 
	('Quadro Energia 1', 'af05460c-3a4f-471a-a961-91cede533217'),
	('Quadro Baterias 10', 'bceb31f2-8dfc-4c10-bfce-ec81dda8da0c'),
	('Quadro Energia 10', 'eca72bb4-adc8-421f-8844-79b4b03c5cbe');

SELECT * from quadros
"739e12e0-3c21-42b1-a2c9-23c009dc968c"	"Quadro Energia 1"
"f1f90522-c81f-4f99-a3ce-979868771384"	"Quadro Baterias 10"
"84d7ba0e-605b-4bbc-a63e-fa6c4b803aaf"	"Quadro Energia 10"
*/


/*
INSERT INTO dispositivos (dispositivo, quadro_id)
VALUES 
	('Disjuntor A', '739e12e0-3c21-42b1-a2c9-23c009dc968c'),
	('Disjuntor B', '739e12e0-3c21-42b1-a2c9-23c009dc968c'),
	('Disjuntor C', '739e12e0-3c21-42b1-a2c9-23c009dc968c'),

	('Disjuntor Z', 'f1f90522-c81f-4f99-a3ce-979868771384');
	
SELECT * from dispositivos
"b6bca7ef-b7ab-4f31-ac76-646bb7b9c414"	"Disjuntor A"
"59fb4105-4709-4bd2-b1df-f617afbad0bb"	"Disjuntor B"
"49be7b6c-8df2-4d08-9fbd-c1cf6e718b99"	"Disjuntor C"
"1c04315c-5ada-4b84-8385-206453f34918"	"Disjuntor Z"
*/



