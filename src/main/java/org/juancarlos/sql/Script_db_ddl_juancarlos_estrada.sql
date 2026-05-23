-- drop database cineclickdb_in4cm;
create database if not exists cineclickdb_in4cm;
use cineclickdb_in4cm;

-- Parte de DDL



create table peliculas (
    id int primary key,
    titulo varchar(150),
    fecha_estreno date,
    clasificacion_edad int
);

create table actores (
    nombre_artistico varchar(100) primary key,
    fecha_nacimiento date,
    nacionalidad varchar(100)
);

create table papel (
    nombre_personaje varchar(100) primary key
);

create table usuarios (
    username varchar(100) primary key,
    email varchar(100) unique,
    password_hash varchar(100)
);



create table participaciones (
    id_participacion int auto_increment primary key,
    id_pelicula int,
    nombre_artistico varchar(100),
    nombre_personaje varchar(100),
    constraint fk_participacion_pelicula 
        foreign key (id_pelicula) references peliculas(id) 
        on delete cascade on update cascade,
    constraint fk_participacion_actor 
        foreign key (nombre_artistico) references actores(nombre_artistico) 
        on delete cascade on update cascade,
    constraint fk_participacion_papel 
        foreign key (nombre_personaje) references papel(nombre_personaje) 
        on delete cascade on update cascade
);

create table usuario_favoritos (
    username varchar(100),
    id_pelicula int,
    primary key (username, id_pelicula),
    constraint fk_fav_usuario 
        foreign key (username) references usuarios(username) 
        on delete cascade on update cascade,
    constraint fk_fav_pelicula 
        foreign key (id_pelicula) references peliculas(id) 
        on delete cascade on update cascade
);


-- vistas (views)


create  view vw_detalle_participaciones as
select 
    P.titulo as pelicula,
    A.nombre_artistico as actor,
    PA.nombre_personaje as personaje,
    A.nacionalidad
from participaciones PA
join peliculas P on PA.id_pelicula = P.id
join actores A on PA.nombre_artistico = A.nombre_artistico;

create view vw_usuario_peliculas_favoritas as
select 
    U.username,
    U.email,
    P.titulo as pelicula_favorita,
    P.clasificacion_edad
from usuario_favoritos UF
join usuarios U on UF.username = U.username
join peliculas P on UF.id_pelicula = P.id;


-- delimiter tabla: peliculas


delimiter //
create procedure sp_crear_pelicula(in _id int, in _titulo varchar(150), in _fecha date, in _edad int)
begin
    insert into peliculas (id, titulo, fecha_estreno, clasificacion_edad) values (_id, _titulo, _fecha, _edad);
end //
delimiter ;

delimiter //
create procedure sp_listar_peliculas()
begin
    select * from peliculas;
end //
delimiter ;

delimiter //
create procedure sp_buscar_pelicula(in _id int)
begin
    select * from peliculas where id = _id;
end //
delimiter ;

delimiter //
create procedure sp_actualizar_pelicula(in _id int, in _titulo varchar(150), in _fecha date, in _edad int)
begin
    update peliculas set titulo = _titulo, fecha_estreno = _fecha, clasificacion_edad = _edad where id = _id;
end //
delimiter ;

delimiter //
create procedure sp_eliminar_pelicula(in _id int)
begin
    delete from peliculas where id = _id;
end //
delimiter ;

-- delimiter tabla: actores

delimiter //
create procedure sp_crear_actor(in _nombre varchar(100), in _fecha date, in _nacionalidad varchar(100))
begin
    insert into actores (nombre_artistico, fecha_nacimiento, nacionalidad) values (_nombre, _fecha, _nacionalidad);
end //
delimiter ;

delimiter //
create procedure sp_listar_actores()
begin
    select * from actores;
end //
delimiter ;

delimiter //
create procedure sp_buscar_actor(in _nombre varchar(100))
begin
    select * from actores where nombre_artistico = _nombre;
end //
delimiter ;

delimiter //
create procedure sp_actualizar_actor(in _nombre varchar(100), in _nueva_fecha date, in _nueva_nacionalidad varchar(100))
begin
    update actores set fecha_nacimiento = _nueva_fecha, nacionalidad = _nueva_nacionalidad where nombre_artistico = _nombre;
end //
delimiter ;

delimiter //
create procedure sp_eliminar_actor(in _nombre varchar(100))
begin
    delete from actores where nombre_artistico = _nombre;
end //
delimiter ;


-- delimiter tabla: papel


delimiter //
create procedure sp_crear_papel(in _personaje varchar(100))
begin
    insert into papel (nombre_personaje) values (_personaje);
end //
delimiter ;

delimiter //
create procedure sp_listar_papeles()
begin
    select * from papel;
end //
delimiter ;

delimiter //
create procedure sp_buscar_papel(in _personaje varchar(100))
begin
    select * from papel where nombre_personaje = _personaje;
end //
delimiter ;

delimiter //
create procedure sp_actualizar_papel(in _personaje_viejo varchar(100), in _personaje_nuevo varchar(100))
begin
    update papel set nombre_personaje = _personaje_nuevo where nombre_personaje = _personaje_viejo;
end //
delimiter ;

delimiter //
create procedure sp_eliminar_papel(in _personaje varchar(100))
begin
    delete from papel where nombre_personaje = _personaje;
end //
delimiter ;


-- delimiter tabla: usuarios


delimiter //
create procedure sp_crear_usuario(in _username varchar(100), in _email varchar(100), in _pass varchar(100))
begin
    insert into usuarios (username, email, password_hash) values (_username, _email, _pass);
end //
delimiter ;

delimiter //
create procedure sp_listar_usuarios()
begin
    select * from usuarios;
end //
delimiter ;

delimiter //
create procedure sp_buscar_usuario(in _username varchar(100))
begin
    select * from usuarios where username = _username;
end //
delimiter ;

delimiter //
create procedure sp_actualizar_usuario(in _username varchar(100), in _email varchar(100), in _pass varchar(100))
begin
    update usuarios set email = _email, password_hash = _pass where username = _username;
end //
delimiter ;

delimiter //
create procedure sp_eliminar_usuario(in _username varchar(100))
begin
    delete from usuarios where username = _username;
end //
delimiter ;