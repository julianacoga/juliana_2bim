CREATE TABLE USUARIO(
id SERIAL PRIMARY KEY,
nome_user VARCHAR(50),
data_nascimento DATE,
email VARCHAR(100) UNIQUE NOT NULL,
senha VARCHAR(15) NOT NULL
);

CREATE TABLE EVENTO (
id SERIAL PRIMARY KEY,
nome_evento VARCHAR(100),
descricao TEXT,
data_evento DATE,
horario TIME NOT NULL,
categoria VARCHAR(20),
local VARCHAR(100),
capacidade INT,
criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE INSCRICOES (
id SERIAL PRIMARY KEY,
usuario_id INT NOT NULL,
evento_id INT NOT NULL,
data_inscricao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
UNIQUE(usuario_id, evento_id),
FOREIGN KEY (usuario_id) REFERENCES USUARIO (id) ON DELETE CASCADE,
FOREIGN KEY (evento_id) REFERENCES EVENTO (id) ON DELETE CASCADE
);

INSERT INTO EVENTO
(nome_evento, descricao, data_evento, horario, categoria, local, capacidade)
VALUES

('Festival de Rock', 'Bandas locais e regionais.', '2026-07-05', '19:00', 'Musica', 'Parque de Exposição', 500),
('Noite do Samba', 'Apresentacoes de samba ao vivo.', '2026-07-08', '20:00', 'Musica', 'Praca Central', 300),
('Show Acustico', 'Musica ao vivo em ambiente intimista.', '2026-07-12', '21:00', 'Musica', 'Teatro Municipal', 200),
('Festival Sertanejo', 'Grandes sucessos do sertanejo.', '2026-07-15', '20:00', 'Musica', 'Parque de Exposição', 800),
('Batalha de Bandas', 'Competicao musical entre grupos locais.', '2026-07-18', '18:00', 'Musica', 'Centro Cultural', 250),

('Hackathon DW1', 'Desenvolvimento de projetos inovadores.', '2026-08-02', '08:00', 'Tecnologia', 'UTFPR', 120),
('Palestra IA', 'Aplicacoes da inteligencia artificial.', '2026-08-05', '19:00', 'Tecnologia', 'Auditorio UTFPR', 150),
('Workshop React', 'Introducao ao React.', '2026-08-09', '14:00', 'Tecnologia', 'Lab Informatica', 60),
('Bootcamp Web', 'Desenvolvimento full stack.', '2026-08-12', '09:00', 'Tecnologia', 'Casa do Empreendedor', 100),
('Semana Tech', 'Tecnologia e inovacao.', '2026-08-15', '18:30', 'Tecnologia', 'Centro Eventos', 300),

('Torneio Valorant', 'Competicao de Valorant.', '2026-07-20', '13:00', 'Games', 'Arena Digital', 100),
('Campeonato LoL', 'Partidas entre equipes.', '2026-07-23', '14:00', 'Games', 'Arena Digital', 120),
('Feira Geek', 'Cosplay e cultura pop.', '2026-07-26', '10:00', 'Games', 'Centro Eventos', 400),
('Noite Gamer', 'Jogos livres para todos.', '2026-07-29', '18:00', 'Games', 'Arena Digital', 150),
('Torneio FIFA', 'Competicao de futebol virtual.', '2026-08-01', '15:00', 'Games', 'Arena Digital', 80),

('Corrida 5K', 'Corrida aberta ao publico.', '2026-08-03', '07:00', 'Esporte', 'Parque Lago', 500),
('Torneio de Volei', 'Competicao municipal.', '2026-08-06', '09:00', 'Esporte', 'Ginasio Municipal', 200),
('Campeonato Futsal', 'Equipes da regiao.', '2026-08-10', '18:00', 'Esporte', 'Ginasio Municipal', 250),
('Pedalada Noturna', 'Passeio ciclístico.', '2026-08-14', '20:00', 'Esporte', 'Praca Central', 180),
('Festival Esportivo', 'Diversas modalidades.', '2026-08-17', '08:00', 'Esporte', 'Complexo Esportivo', 600),

('Festival Food Truck', 'Comidas variadas.', '2026-08-20', '17:00', 'Gastronomia', 'Praca Central', 400),
('Feira Gastronomica', 'Sabores da regiao.', '2026-08-22', '11:00', 'Gastronomia', 'Centro Eventos', 300),
('Workshop de Pizza', 'Aprenda receitas artesanais.', '2026-08-24', '18:00', 'Gastronomia', 'Escola Culinaria', 50),
('Festival do Chocolate', 'Degustacoes e vendas.', '2026-08-26', '15:00', 'Gastronomia', 'Praca Central', 350),
('Noite Italiana', 'Jantar tematico.', '2026-08-28', '20:00', 'Gastronomia', 'Centro Cultural', 120),

('Mostra Cultural', 'Exposicoes artisticas.', '2026-09-02', '18:00', 'Cultura', 'Casa da Cultura', 200),
('Festival de Teatro', 'Apresentacoes teatrais.', '2026-09-04', '19:30', 'Cultura', 'Teatro Municipal', 250),
('Feira do Livro', 'Autores e editoras.', '2026-09-06', '09:00', 'Cultura', 'Biblioteca Central', 300),
('Noite da Poesia', 'Recitais poeticos.', '2026-09-08', '20:00', 'Cultura', 'Centro Cultural', 120),
('Festival de Danca', 'Grupos de danca regionais.', '2026-09-10', '19:00', 'Cultura', 'Teatro Municipal', 280),

('Feira de Profissoes', 'Conheca cursos e carreiras.', '2026-09-12', '09:00', 'Academico', 'UTFPR', 500),
('Semana Academica TI', 'Palestras e minicursos.', '2026-09-15', '19:00', 'Academico', 'UTFPR', 300),
('Workshop ABNT', 'Normas para trabalhos.', '2026-09-17', '14:00', 'Academico', 'UNESPAR', 60),
('Palestra Empreendedorismo', 'Criacao de negocios.', '2026-09-20', '19:30', 'Academico', 'Auditorio', 180),
('Mostra Cientifica', 'Projetos de pesquisa.', '2026-09-23', '08:00', 'Academico', 'UTFPR', 250),

('Encontro de Fotografia', 'Tecnicas e exposicoes.', '2026-10-01', '18:00', 'Cultura', 'Casa da Cultura', 100),
('Festival Anime', 'Anime e cosplay.', '2026-10-03', '10:00', 'Games', 'Centro Eventos', 500),
('Workshop Python', 'Programacao para iniciantes.', '2026-10-05', '14:00', 'Tecnologia', 'Casa do Empreendedor', 70),
('Show Pop', 'Artistas independentes.', '2026-10-07', '20:00', 'Musica', 'Arena de Eventos', 700),
('Campeonato Xadrez', 'Competicao aberta.', '2026-10-09', '09:00', 'Esporte', 'Centro Cultural', 90),

('Festival Oriental', 'Cultura asiatica.', '2026-10-11', '11:00', 'Cultura', 'Praca Central', 400),
('Feira de Startups', 'Empresas inovadoras.', '2026-10-13', '09:00', 'Tecnologia', 'Centro Eventos', 250),
('Noite do Jazz', 'Apresentacoes musicais.', '2026-10-15', '21:00', 'Musica', 'Teatro Municipal', 180),
('Maratona de Programacao', 'Desafios de codigo.', '2026-10-18', '08:00', 'Tecnologia', 'Casa do Empreendedor', 100),
('Festival de Inverno', 'Cultura e gastronomia.', '2026-10-20', '17:00', 'Cultura', 'Praca Central', 600),

('Encontro de Carros', 'Exposicao automotiva.', '2026-10-22', '10:00', 'Cultura', 'Parque Exposicoes', 350),
('Torneio CS2', 'Competicao de Counter-Strike.', '2026-10-24', '13:00', 'Games', 'Arena Digital', 120),
('Corrida Noturna', 'Evento esportivo noturno.', '2026-10-26', '20:00', 'Esporte', 'Parque Lago', 400),
('Festival da Primavera', 'Musica e arte.', '2026-10-28', '16:00', 'Cultura', 'Praca Central', 500),
('Encerramento Tech', 'Networking e palestras.', '2026-10-30', '19:00', 'Tecnologia', 'Centro Eventos', 220);

INSERT INTO USUARIO
(nome_user, data_nascimento, email, senha)
VALUES
('Ana Clara Santos', '2007-03-22', 'ana.clara@email.com', '123456'),
('Pedro Henrique Allen', '2008-11-15', 'pedro.henrique@email.com', '123456'),
('Maria Eduarda Bueno', '2007-08-30', 'maria.eduarda@email.com', '123456'),
('Lucas Gabriel Rodrigues', '2008-01-17', 'lucas.gabriel@email.com', '123456'),
('Beatriz Souza Lima', '2007-06-12', 'beatriz.souza@email.com', '123456'),
('Joao Vitor Marques', '2008-09-05', 'joao.vitor@email.com', '123456'),
('Larissa Alves', '2007-12-01', 'larissa.alves@email.com', '123456'),
('Matheus Lima', '2008-04-18', 'matheus.lima@email.com', '123456'),
('Gabriela Costa', '2007-10-27', 'gabriela.costa@email.com', '123456'),
('Rafael Martins', '2008-02-09', 'rafael.martins@email.com', '123456'),
('Isabela Ferreira', '2007-07-16', 'isabela.ferreira@email.com', '123456'),
('Bruno Carvalho', '2008-12-20', 'bruno.carvalho@email.com', '123456'),
('Amanda Rocha', '2007-05-03', 'amanda.rocha@email.com', '123456'),
('Thiago Santos', '2008-08-11', 'thiago.santos@email.com', '123456'),
('Camila Ribeiro', '2007-09-28', 'camila.ribeiro@email.com', '123456'),
('Gustavo Oliveira', '2008-03-14', 'gustavo.oliveira@email.com', '123456'),
('Yasmin Fernandes', '2007-11-08', 'yasmin.fernandes@email.com', '123456'),
('Felipe Almeida', '2008-07-02', 'felipe.almeida@email.com', '123456'),
('Sofia Pereira', '2007-04-25', 'sofia.pereira@email.com', '123456'),
('Leonardo Araujo', '2008-10-19', 'leonardo.araujo@email.com', '123456'),
('Manuela Gomes', '2007-01-13', 'manuela.gomes@email.com', '123456'),
('Vinicius Melo', '2008-06-21', 'vinicius.melo@email.com', '123456'),
('Julia Barbosa', '2007-08-07', 'julia.barbosa@email.com', '123456'),
('Enzo Rodrigues', '2008-02-28', 'enzo.rodrigues@email.com', '123456'),
('Valentina Castro', '2007-12-15', 'valentina.castro@email.com', '123456'),
('Miguel Nunes', '2008-05-06', 'miguel.nunes@email.com', '123456'),
('Helena Dias', '2007-09-09', 'helena.dias@email.com', '123456'),
('Arthur Teixeira', '2008-11-23', 'arthur.teixeira@email.com', '123456'),
('Laura Mendes', '2007-03-31', 'laura.mendes@email.com', '123456'),
('Cristiano Ronaldo', '1982-02-05', 'cristianoronaldo@email.com', '123456'),
('Ursula dos Anjos', '1991-04-30', 'ursula.anjos@email.com', '123456'),
('Bella Silveira', '1972-07-18', 'bellasilveira@email.com', '123456'),
('Nicolas Mendes', '2001-09-14', 'nicolas.mendes@email.com', '123456'),
('Mariana Carvalho', '2008-12-22', 'mari.carvalho@email.com', '123456'),
('Yuri Nacagawa','2005-01-06','yuri.nacagawa@email.com','123456'),
('Mario Figueredo','1979-03-12','mario.figueredo@email.com','123456'),
('Arnaldo Jabor','1971-05-12','arnaldo.jabor@email.com','123456'),
('Bento Carneiro','2004-03-07','bento.carneiro@email.com','123456');

SELECT *
FROM eventos
WHERE data_evento >= CURRENT_DATE
ORDER BY data_evento
LIMIT 4;