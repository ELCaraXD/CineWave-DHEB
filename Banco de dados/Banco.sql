<<<<<<< HEAD
/* Lógico_1: */

CREATE DATABASE CineDHEB;
USE CineDHEB;

CREATE TABLE usuario (
    nome VARCHAR(100) PRIMARY KEY,
    senha VARCHAR(100),
    id INTEGER
);

CREATE TABLE filmes (
    nome VARCHAR(120) PRIMARY KEY,
    categoria VARCHAR(100),
    elenco VARCHAR(250),
    lancamento DATE,
    direcao VARCHAR(100),
    avaliacao DECIMAL(10,2)
    valor DECIMAL(10,2)
);

CREATE TABLE compra (
    n_venda INTEGER PRIMARY KEY,
    nome_usuario VARCHAR(100),
    valor DECIMAL(10,2),
    datahora DATE,
    filmes INTEGER,
    forma_pagamento VARCHAR(100),
    fk_usuario_nome VARCHAR(100)
);

CREATE TABLE carrinho (
    id_carrinho INTEGER PRIMARY KEY,
    qtd_filmes INTEGER,
    valor_carrinho DECIMAL(10,2)
);

CREATE TABLE pertencem_a__filmes_compra_carrinho (
    fk_filmes_nome VARCHAR(120),
    fk_compra_n_venda INTEGER,
    fk_carrinho_id_carrinho INTEGER
);

CREATE TABLE compoem_o (
    fk_filmes_nome VARCHAR(120),
    fk_carrinho_id_carrinho INTEGER
);
 
ALTER TABLE compra ADD CONSTRAINT FK_compra_2
    FOREIGN KEY (fk_usuario_nome)
    REFERENCES usuario (nome)
    ON DELETE CASCADE;
 
ALTER TABLE pertencem_a__filmes_compra_carrinho ADD CONSTRAINT FK_pertencem_a__filmes_compra_carrinho_1
    FOREIGN KEY (fk_filmes_nome)
    REFERENCES filmes (nome)
    ON DELETE NO ACTION;
 
ALTER TABLE pertencem_a__filmes_compra_carrinho ADD CONSTRAINT FK_pertencem_a__filmes_compra_carrinho_2
    FOREIGN KEY (fk_compra_n_venda)
    REFERENCES compra (n_venda)
    ON DELETE NO ACTION;
 
ALTER TABLE pertencem_a__filmes_compra_carrinho ADD CONSTRAINT FK_pertencem_a__filmes_compra_carrinho_3
    FOREIGN KEY (fk_carrinho_id_carrinho)
    REFERENCES carrinho (id_carrinho)
    ON DELETE RESTRICT;
 
ALTER TABLE compoem_o ADD CONSTRAINT FK_compoem_o_1
    FOREIGN KEY (fk_filmes_nome)
    REFERENCES filmes (nome)
    ON DELETE SET NULL;
 
ALTER TABLE compoem_o ADD CONSTRAINT FK_compoem_o_2
    FOREIGN KEY (fk_carrinho_id_carrinho)
    REFERENCES carrinho (id_carrinho)
    ON DELETE SET NULL;


   INSERT INTO filmes (nome,categoria,elenco,lancamento,direcao,avaliacao,valor) 
  VALUES (
    '2001: Uma Odisseia no Espaço',
    'ficcao cientifica',
    'Dullea, Gary, Rositer, Silvester',
    '1968-04-29',
    'Stanley Kubrick',8.3,33.0);

  INSERT INTO filmes (nome,categoria,elenco,lancamento,direcao,avaliacao,valor) 
  VALUES (
    'Ace Ventura: Um Detetive Diferente',
    'Comedia',
    'Jim Carrey, Sean Young, Udo Kier, Courteney Cox',
    '1994-02-04',
    'Tom Shadyac',6.9,25.0);

  INSERT INTO filmes (nome,categoria,elenco,lancamento,direcao,avaliacao,valor) 
  VALUES (
    'Annabelle',
    'Terror',
    'Alfre Woodard, Annabelle Wallis, Tony Amendola, Ward Horton',
    '2014-09-09',
    'Jonh R. Leonneti',5.5,18.0);

  INSERT INTO filmes (nome,categoria,elenco,lancamento,direcao,avaliacao,valor) 
  VALUES (
    'Como perder um homem em 10 dias',
    'Comedia',
    'Matthew McConaughey, Kate Hudson, Adam Goldberg, Kathryn Hahn',
    '2003-04-17',
    'Donald Petrie',6.5,27.0);

  INSERT INTO filmes (nome,categoria,elenco,lancamento,direcao,avaliacao,valor) 
  VALUES (
    'Devoradores de estrelas',
    'ficcao cientifica',
    'Ryan Gosling, Sandra Huller, Milly Alcock, Lionel Boyce',
    '2026-03-19',
    'Phil Lord e Christopher Miller',8.3,37.0);

  INSERT INTO filmes (nome,categoria,elenco,lancamento,direcao,avaliacao,valor) 
  VALUES (
    'Diario de uma paixao',
    'Romance',
    'Ryan Gosling, Rachel McAdams, James Garner, Gena Rowlands',
    '2004-08-13',
    'Nick Cassavetes',7.3,27.0);

    INSERT INTO filmes (nome,categoria,elenco,lancamento,direcao,avaliacao,valor) 
  VALUES (
    'O Drama',
    'Drama',
    'Zendaya, Robert Pattinson, Alana Haim, Mamoudou Athie',
    '2026-04-09',
    'Kristoffer Borgli',7.5,35.0);

    INSERT INTO filmes (nome,categoria,elenco,lancamento,direcao,avaliacao,valor) 
  VALUES (
    'Extraordinario',
    'Drama',
    'Jacob Tremblay, Julia Roberts, Owen Wilson, Izabela Vidovic',
    '2017-12-07',
    'Stephen Chbosky',7.9,30.0);

     INSERT INTO filmes (nome,categoria,elenco,lancamento,direcao,avaliacao,valor) 
  VALUES (
    'Gente Grande 1',
    'Comédia',
    'Adam Sandler, Kevin James, Chris Rock, David Spade',
    '2010-12-24',
    'Dennis Dugan',6.0,20.0);

    INSERT INTO filmes (nome,categoria,elenco,lancamento,direcao,avaliacao,valor) 
  VALUES (
    'Gente Grande 2',
    'Comédia',
    'Adam Sandler, Kevin James, Chris Rock, David Spade',
    '2013-07-12',
    'Dennis Dugan',5.4,18.0);

    INSERT INTO filmes (nome,categoria,elenco,lancamento,direcao,avaliacao,valor) 
  VALUES (
    'Interestelar',
    'Ficção científica',
    'Matthew McConaughey, Anne Hathaway, Jessica Chastain, Michael Caine',
    '2013-07-12',
    'Dennis Dugan',8.7,45.0);

    INSERT INTO filmes (nome,categoria,elenco,lancamento,direcao,avaliacao,valor) 
  VALUES (
    'Missão Impossível',
    'Ação',
    'Tom Cruise, Jon Voight, Emmanuelle Beart, Ving Rhames',
    '1996-07-12',
    'Brian De Palma',7.2,45.0);

    INSERT INTO filmes (nome,categoria,elenco,lancamento,direcao,avaliacao,valor) 
  VALUES (
    'Missao Impossivel - O Acerto Final',
    'Ação',
    'Tom Cruise, Hayley Atwell, Ving Rhames, Simon Pegg',
    '2025-05-23',
    'Christopher McQuarrie',7.7,40.0);

     INSERT INTO filmes (nome,categoria,elenco,lancamento,direcao,avaliacao,valor) 
  VALUES (
    'Rambo: Programado para Matar',
    'Ação',
    'Sylvester Stallone, Richard Crenna, Brian Dennehy, David Caruso',
    '1982-11-06',
    'Ted Kotcheff',7.7,45.0);

     INSERT INTO filmes (nome,categoria,elenco,lancamento,direcao,avaliacao,valor) 
  VALUES (
    'Telefone Preto',
    'Terror',
    'Ethan Hawke, Mason Thames, Madeleine McGraw, Jeremy Davies',
    '2022-07-24',
    'Scott Derrickson',6.9,30.0);


  
SELECT * FROM usuario WHERE nome = '$login' and senha = '$senha'
INSERT INTO usuario (nome, senha) values ('$login','$senha')
=======
/* Lógico_1: */

CREATE DATABASE CineDHEB;
USE CineDHEB;

CREATE TABLE usuario (
    nome VARCHAR(100) PRIMARY KEY,
    senha VARCHAR(100),
    id INTEGER
);

CREATE TABLE filmes (
    nome VARCHAR(120) PRIMARY KEY,
    categoria VARCHAR(100),
    elenco VARCHAR(250),
    lancamento DATE,
    direcao VARCHAR(100),
    avaliacao DECIMAL(10,2)
    valor DECIMAL(10,2)
);

CREATE TABLE compra (
    n_venda INTEGER PRIMARY KEY,
    nome_usuario VARCHAR(100),
    valor DECIMAL(10,2),
    datahora DATE,
    filmes INTEGER,
    forma_pagamento VARCHAR(100),
    fk_usuario_nome VARCHAR(100)
);

CREATE TABLE carrinho (
    id_carrinho INTEGER PRIMARY KEY,
    qtd_filmes INTEGER,
    valor_carrinho DECIMAL(10,2)
);

CREATE TABLE pertencem_a__filmes_compra_carrinho (
    fk_filmes_nome VARCHAR(120),
    fk_compra_n_venda INTEGER,
    fk_carrinho_id_carrinho INTEGER
);

CREATE TABLE compoem_o (
    fk_filmes_nome VARCHAR(120),
    fk_carrinho_id_carrinho INTEGER
);
 
ALTER TABLE compra ADD CONSTRAINT FK_compra_2
    FOREIGN KEY (fk_usuario_nome)
    REFERENCES usuario (nome)
    ON DELETE CASCADE;
 
ALTER TABLE pertencem_a__filmes_compra_carrinho ADD CONSTRAINT FK_pertencem_a__filmes_compra_carrinho_1
    FOREIGN KEY (fk_filmes_nome)
    REFERENCES filmes (nome)
    ON DELETE NO ACTION;
 
ALTER TABLE pertencem_a__filmes_compra_carrinho ADD CONSTRAINT FK_pertencem_a__filmes_compra_carrinho_2
    FOREIGN KEY (fk_compra_n_venda)
    REFERENCES compra (n_venda)
    ON DELETE NO ACTION;
 
ALTER TABLE pertencem_a__filmes_compra_carrinho ADD CONSTRAINT FK_pertencem_a__filmes_compra_carrinho_3
    FOREIGN KEY (fk_carrinho_id_carrinho)
    REFERENCES carrinho (id_carrinho)
    ON DELETE RESTRICT;
 
ALTER TABLE compoem_o ADD CONSTRAINT FK_compoem_o_1
    FOREIGN KEY (fk_filmes_nome)
    REFERENCES filmes (nome)
    ON DELETE SET NULL;
 
ALTER TABLE compoem_o ADD CONSTRAINT FK_compoem_o_2
    FOREIGN KEY (fk_carrinho_id_carrinho)
    REFERENCES carrinho (id_carrinho)
    ON DELETE SET NULL;


   INSERT INTO filmes (nome,categoria,elenco,lancamento,direcao,avaliacao,valor) 
  VALUES (
    '2001: Uma Odisseia no Espaço',
    'ficcao cientifica',
    'Dullea, Gary, Rositer, Silvester',
    '1968-04-29',
    'Stanley Kubrick',8.3,33.0);

  INSERT INTO filmes (nome,categoria,elenco,lancamento,direcao,avaliacao,valor) 
  VALUES (
    'Ace Ventura: Um Detetive Diferente',
    'Comedia',
    'Jim Carrey, Sean Young, Udo Kier, Courteney Cox',
    '1994-02-04',
    'Tom Shadyac',6.9,25.0);

  INSERT INTO filmes (nome,categoria,elenco,lancamento,direcao,avaliacao,valor) 
  VALUES (
    'Annabelle',
    'Terror',
    'Alfre Woodard, Annabelle Wallis, Tony Amendola, Ward Horton',
    '2014-09-09',
    'Jonh R. Leonneti',5.5,18.0);

  INSERT INTO filmes (nome,categoria,elenco,lancamento,direcao,avaliacao,valor) 
  VALUES (
    'Como perder um homem em 10 dias',
    'Comedia',
    'Matthew McConaughey, Kate Hudson, Adam Goldberg, Kathryn Hahn',
    '2003-04-17',
    'Donald Petrie',6.5,27.0);

  INSERT INTO filmes (nome,categoria,elenco,lancamento,direcao,avaliacao,valor) 
  VALUES (
    'Devoradores de estrelas',
    'ficcao cientifica',
    'Ryan Gosling, Sandra Huller, Milly Alcock, Lionel Boyce',
    '2026-03-19',
    'Phil Lord e Christopher Miller',8.3,37.0);

  INSERT INTO filmes (nome,categoria,elenco,lancamento,direcao,avaliacao,valor) 
  VALUES (
    'Diario de uma paixao',
    'Romance',
    'Ryan Gosling, Rachel McAdams, James Garner, Gena Rowlands',
    '2004-08-13',
    'Nick Cassavetes',7.3,27.0);

    INSERT INTO filmes (nome,categoria,elenco,lancamento,direcao,avaliacao,valor) 
  VALUES (
    'O Drama',
    'Drama',
    'Zendaya, Robert Pattinson, Alana Haim, Mamoudou Athie',
    '2026-04-09',
    'Kristoffer Borgli',7.5,35.0);

    INSERT INTO filmes (nome,categoria,elenco,lancamento,direcao,avaliacao,valor) 
  VALUES (
    'Extraordinario',
    'Drama',
    'Jacob Tremblay, Julia Roberts, Owen Wilson, Izabela Vidovic',
    '2017-12-07',
    'Stephen Chbosky',7.9,30.0);

     INSERT INTO filmes (nome,categoria,elenco,lancamento,direcao,avaliacao,valor) 
  VALUES (
    'Gente Grande 1',
    'Comédia',
    'Adam Sandler, Kevin James, Chris Rock, David Spade',
    '2010-12-24',
    'Dennis Dugan',6.0,20.0);

    INSERT INTO filmes (nome,categoria,elenco,lancamento,direcao,avaliacao,valor) 
  VALUES (
    'Gente Grande 2',
    'Comédia',
    'Adam Sandler, Kevin James, Chris Rock, David Spade',
    '2013-07-12',
    'Dennis Dugan',5.4,18.0);

    INSERT INTO filmes (nome,categoria,elenco,lancamento,direcao,avaliacao,valor) 
  VALUES (
    'Interestelar',
    'Ficção científica',
    'Matthew McConaughey, Anne Hathaway, Jessica Chastain, Michael Caine',
    '2013-07-12',
    'Dennis Dugan',8.7,45.0);

    INSERT INTO filmes (nome,categoria,elenco,lancamento,direcao,avaliacao,valor) 
  VALUES (
    'Missão Impossível',
    'Ação',
    'Tom Cruise, Jon Voight, Emmanuelle Beart, Ving Rhames',
    '1996-07-12',
    'Brian De Palma',7.2,45.0);

    INSERT INTO filmes (nome,categoria,elenco,lancamento,direcao,avaliacao,valor) 
  VALUES (
    'Missao Impossivel - O Acerto Final',
    'Ação',
    'Tom Cruise, Hayley Atwell, Ving Rhames, Simon Pegg',
    '2025-05-23',
    'Christopher McQuarrie',7.7,40.0);

     INSERT INTO filmes (nome,categoria,elenco,lancamento,direcao,avaliacao,valor) 
  VALUES (
    'Rambo: Programado para Matar',
    'Ação',
    'Sylvester Stallone, Richard Crenna, Brian Dennehy, David Caruso',
    '1982-11-06',
    'Ted Kotcheff',7.7,45.0);

     INSERT INTO filmes (nome,categoria,elenco,lancamento,direcao,avaliacao,valor) 
  VALUES (
    'Telefone Preto',
    'Terror',
    'Ethan Hawke, Mason Thames, Madeleine McGraw, Jeremy Davies',
    '2022-07-24',
    'Scott Derrickson',6.9,30.0);


  
SELECT * FROM usuario WHERE nome = '$login' and senha = '$senha'
INSERT INTO usuario (nome, senha) values ('$login','$senha')
>>>>>>> d3c7b7119f83927404a77d5351d7c643ac0dfd43
SELECT nome,avaliacao from filmes where avaliacao > 7.0