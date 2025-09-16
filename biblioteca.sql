CREATE DATABASE biblioteca;
USE biblioteca;

CREATE TABLE AUTOR (
    id_autor INT PRIMARY KEY,
    nombre VARCHAR(100),
    nacionalidad VARCHAR(50)
);

CREATE TABLE LIBRO (
    id_libro INT PRIMARY KEY,
    titulo VARCHAR(100),
    genero VARCHAR(50),
    año_publicacion YEAR
);

CREATE TABLE ESCRIBE (
    id_autor INT,
    id_libro INT,
    PRIMARY KEY (id_autor, id_libro),
    FOREIGN KEY (id_autor) REFERENCES AUTOR(id_autor),
    FOREIGN KEY (id_libro) REFERENCES LIBRO(id_libro)
);

CREATE TABLE PRESTAMO (
    id_prestamo INT PRIMARY KEY,
    id_libro INT,
    nombre_usuario VARCHAR(100),
    fecha_prestamo DATE,
    fecha_devolucion DATE,
    FOREIGN KEY (id_libro) REFERENCES LIBRO(id_libro)
);
