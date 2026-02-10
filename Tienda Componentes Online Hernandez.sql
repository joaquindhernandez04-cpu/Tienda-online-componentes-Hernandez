CREATE DATABASE IF NOT EXISTS TIENDA_COMPONENTES;
USE TIENDA_COMPONENTES;

-- TABLA usuarios--
 CREATE TABLE IF NOT EXISTS usuario(
	id_usuario INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	nombre_usuario VARCHAR(50),
	apellido_usuario VARCHAR(50),
	email_usuario VARCHAR(80) NOT NULL UNIQUE,
	direccion_usuario VARCHAR(150),
    registro_usuario DATETIME DEFAULT CURRENT_TIMESTAMP);
    
-- TABLA marca--
CREATE TABLE IF NOT EXISTS marca(
	id_marca int PRIMARY KEY NOT NULL AUTO_INCREMENT,
    nombre_marca VARCHAR(50) NOT NULL UNIQUE);
    
-- TABLA categorias --
CREATE TABLE IF NOT EXISTS categoria(
	id_categoria INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    nombre_categoria VARCHAR(50) NOT NULL UNIQUE);
    
-- TABLA productos--
CREATE TABLE IF NOT EXISTS producto(
		id_producto INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
		nombre_producto VARCHAR(50),
        descripcion_producto text,
        precio_producto DECIMAL,
        stock_producto INT DEFAULT 0,
		id_marca INT NOT NULL,
        id_categoria INT NOT NULL,
        FOREIGN KEY (id_marca) REFERENCES marca(id_marca),
		FOREIGN KEY (id_categoria) REFERENCES categoria(id_categoria));
        
-- TABLA compra --

CREATE TABLE IF NOT EXISTS compra(
		id_producto INT NOT NULL,
        id_usuario INT NOT NULL,
        cantidad_compra INT DEFAULT 1,
        fecha_compra DATETIME DEFAULT CURRENT_TIMESTAMP,
        total_compra DECIMAL DEFAULT 0.00,
         
		PRIMARY KEY(id_producto, id_usuario),
        FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario),
        FOREIGN KEY (id_producto) REFERENCES producto(id_producto));
 