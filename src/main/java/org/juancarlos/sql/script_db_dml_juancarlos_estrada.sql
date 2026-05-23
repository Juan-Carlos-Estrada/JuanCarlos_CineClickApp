-- A continuacion la parte de DML

set foreign_key_checks = 0;
truncate table usuario_favoritos;
truncate table participaciones;
truncate table usuarios;
truncate table papel;
truncate table actores;
truncate table peliculas;
set foreign_key_checks = 1;

-- inserts

-- insert en la tabla peliculas
insert into peliculas values 
(101, 'dune', '2021-10-22', 13),
(102, 'oppenheimer', '2023-07-21', 16),
(103, 'poor things', '2023-12-08', 18),
(104, 'joker', '2019-10-04', 18),
(105, 'barbie', '2023-07-21', 12),
(106, 'interstellar', '2014-11-07', 13),
(107, 'inception', '2010-07-16', 13),
(108, 'the batman', '2022-03-04', 13),
(109, 'gladiator', '2000-05-05', 16),
(110, 'avatar', '2009-12-18', 12),
(111, 'spiderman: no way home', '2021-12-17', 12),
(112, 'whiplash', '2014-10-10', 16),
(113, 'parasite', '2019-05-30', 16),
(114, 'pulp fiction', '1994-10-14', 18),
(115, 'the matrix', '1999-03-31', 16),
(116, 'fight club', '1999-10-15', 18),
(117, 'la la land', '2016-12-09', 12),
(118, 'the dark knight', '2008-07-18', 13),
(119, 'mad max: fury road', '2015-05-15', 16),
(120, 'arrival', '2016-11-11', 13);

-- insert en la tabla actores
insert into actores values 
('oscar isaac', '1979-03-09', 'guatemala'),
('cillian murphy', '1976-05-25', 'irlanda'),
('emma stone', '1988-11-06', 'estados unidos'),
('joaquin phoenix', '1974-10-28', 'estados unidos'),
('margot robbie', '1990-07-02', 'australia'),
('timothee chalamet', '1995-12-27', 'estados unidos'),
('leonardo dicaprio', '1974-11-11', 'estados unidos'),
('robert pattinson', '1986-05-13', 'reino unido'),
('russell crowe', '1964-04-07', 'nueva zelanda'),
('sam worthington', '1976-08-02', 'australia'),
('tom holland', '1996-06-01', 'reino unido'),
('miles teller', '1987-02-20', 'estados unidos'),
('song kang-ho', '1967-01-17', 'corea del sur'),
('john travolta', '1954-02-18', 'estados unidos'),
('keanu reeves', '1964-09-02', 'canada'),
('brad pitt', '1963-12-18', 'estados unidos'),
('ryan gosling', '1980-11-12', 'canada'),
('christian bale', '1974-01-30', 'reino unido'),
('tom hardy', '1977-09-15', 'reino unido'),
('amy adams', '1974-08-20', 'estados unidos');

-- insert en la tabla papel
insert into papel values 
('leto atreides'), ('robert oppenheimer'), ('bella baxter'), ('arthur fleck'), ('barbie'),
('paul atreides'), ('dom cobb'), ('bruce wayne'), ('maximus decimus'), ('jake sully'),
('peter parker'), ('andrew neiman'), ('ki-taek'), ('vincent vega'), ('neo'),
('tyler durden'), ('sebastian wilder'), ('james gordon'), ('max rockatansky'), ('louise banks');

-- insert en la tabla usuarios
insert into usuarios values 
('kinal_user', 'estudiante@kinal.edu.gt', 'pass123'),
('cinefilo_gt', 'pro@mail.com', 'admin456'),
('peli_fan', 'fan@mail.com', 'lovemovies'),
('sql_master', 'db@mail.com', 'root'),
('tester01', 'test@mail.com', '12345'),
('juan_estrada', 'jestrada@mail.com', 'juan2026'),
('carlos_lopez', 'clopez@mail.com', 'carlos99'),
('ana_gomez', 'agomez@mail.com', 'ana7788'),
('luis_martinez', 'lmartinez@mail.com', 'luisito'),
('maria_flores', 'mflores@mail.com', 'maria123'),
('pedro_perez', 'pperez@mail.com', 'pedrito'),
('sofia_ruiz', 'sruiz@mail.com', 'sofiapass'),
('jorge_diaz', 'jdiaz@mail.com', 'jorge00'),
('laura_torres', 'ltorres@mail.com', 'laurita'),
('miguel_angel', 'mangel@mail.com', 'miguel7'),
('elena_vargas', 'evargas@mail.com', 'elena12'),
('david_ortiz', 'dortiz@mail.com', 'david9'),
('lucia_mendez', 'lmendez@mail.com', 'lucia88'),
('fernando_gil', 'fgil@mail.com', 'fernan'),
('andrea_soto', 'asoto@mail.com', 'andrea5');

-- insert para la tabla participaciones
insert into participaciones (id_pelicula, nombre_artistico, nombre_personaje) values 
(101, 'oscar isaac', 'leto atreides'),
(102, 'cillian murphy', 'robert oppenheimer'),
(103, 'emma stone', 'bella baxter'),
(104, 'joaquin phoenix', 'arthur fleck'),
(105, 'margot robbie', 'barbie'),
(101, 'timothee chalamet', 'paul atreides'),
(107, 'leonardo dicaprio', 'dom cobb'),
(108, 'robert pattinson', 'bruce wayne'),
(109, 'russell crowe', 'maximus decimus'),
(110, 'sam worthington', 'jake sully'),
(111, 'tom holland', 'peter parker'),
(112, 'miles teller', 'andrew neiman'),
(113, 'song kang-ho', 'ki-taek'),
(114, 'john travolta', 'vincent vega'),
(115, 'keanu reeves', 'neo'),
(116, 'brad pitt', 'tyler durden'),
(117, 'ryan gosling', 'sebastian wilder'),
(118, 'christian bale', 'bruce wayne'),
(119, 'tom hardy', 'max rockatansky'),
(120, 'amy adams', 'louise banks');

-- insert para la tabla usaurio_favoritos
insert into usuario_favoritos (username, id_pelicula) values
('sofia_ruiz', 101),
('cinefilo_gt', 102),
('peli_fan', 105),
('sql_master', 107),
('tester01', 111),
('jorge_diaz', 101),
('laura_torres', 106),
('carlos_lopez', 108),
('ana_gomez', 112),
('luis_martinez', 114),
('maria_flores', 115),
('pedro_perez', 118),
('sofia_ruiz', 117),
('jorge_diaz', 103),
('laura_torres', 109),
('miguel_angel', 120),
('elena_vargas', 113),
('david_ortiz', 116),
('lucia_mendez', 119),
('andrea_soto', 104);



call sp_crear_pelicula(121, 'se7en', '1995-09-22', 18);
call sp_crear_pelicula(122, 'django unchained', '2012-12-25', 16);
call sp_crear_pelicula(123, 'the departed', '2006-10-06', 16);

call sp_actualizar_pelicula(121, 'seven: pecados capitales', '1995-09-22', 18);
call sp_actualizar_pelicula(122, 'django sin cadenas', '2012-12-25', 16);

call sp_buscar_pelicula(121);
call sp_buscar_pelicula(122);

call sp_eliminar_pelicula(123);
call sp_listar_peliculas();

call sp_crear_actor('morgan freeman', '1937-06-01', 'estados unidos');
call sp_crear_actor('jamie foxx', '1967-12-13', 'estados unidos');
call sp_crear_actor('al pacino', '1940-04-25', 'estados unidos');

call sp_actualizar_actor('morgan freeman', '1937-06-01', 'ee.uu. (oscarizado)');
call sp_actualizar_actor('jamie foxx', '1967-12-13', 'ee.uu. (actor/musico)');

call sp_buscar_actor('morgan freeman');
call sp_buscar_actor('jamie foxx');

call sp_eliminar_actor('al pacino');
call sp_listar_actores();

call sp_crear_papel('william somerset');
call sp_crear_papel('django');
call sp_crear_papel('tony montana');

call sp_actualizar_papel('william somerset', 'detective somerset');
call sp_actualizar_papel('django', 'django freed');

call sp_buscar_papel('detective somerset');
call sp_buscar_papel('django freed');

call sp_eliminar_papel('tony montana');
call sp_listar_papeles();

call sp_crear_usuario('user_test1', 'test1@mail.com', 'abc1');
call sp_crear_usuario('user_test2', 'test2@mail.com', 'abc2');
call sp_crear_usuario('user_test3', 'test3@mail.com', 'abc3');

call sp_actualizar_usuario('user_test1', 'test1_nuevo@mail.com', 'passnew1');
call sp_actualizar_usuario('user_test2', 'test2_nuevo@mail.com', 'passnew2');

call sp_buscar_usuario('user_test1');
call sp_buscar_usuario('user_test2');

call sp_eliminar_usuario('user_test3');
call sp_listar_usuarios();

select * from vw_detalle_participaciones;
select * from vw_usuario_peliculas_favoritas;