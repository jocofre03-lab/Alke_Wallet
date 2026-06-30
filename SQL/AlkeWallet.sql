-- CREACION DE BASE DE DATOS.

CREATE DATABASE IF NOT EXISTS AlkeWallet
CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE AlkeWallet;

DROP VIEW IF EXISTS top5_usuarios;
DROP TABLE IF EXISTS transaccion;
DROP TABLE IF EXISTS usuario;
DROP TABLE IF EXISTS moneda;


-- Creacion de Tabla Mondeda.


CREATE TABLE moneda (
currency_id INT AUTO_INCREMENT PRIMARY KEY,
currency_name VARCHAR(50) NOT NULL,
currency_symbol VARCHAR (10) NOT NULL
);

-- el saldo no puede ser negativo CHECK y creacion de tabla usuario.


CREATE TABLE usuario (
user_id INT AUTO_INCREMENT PRIMARY KEY,
nombre VARCHAR(100) NOT NULL,
correo VARCHAR(100) NOT NULL UNIQUE,
contrasena VARCHAR(200) NOT NULL,
saldo DECIMAL(10,2) NOT NULL DEFAULT 0.00 ,
currency_id INT,
CONSTRAINT fk_usuario_moneda FOREIGN KEY (currency_id) REFERENCES moneda(currency_id),
CONSTRAINT chek_saldo_no_negativo CHECK (saldo >= 0)
);



-- creacion de tabla transaccion, la transacion tambien guardara la moneda.
-- check permite que el importe sea > a 0. 

CREATE TABLE transaccion (
transaction_id INT AUTO_INCREMENT PRIMARY KEY,
sender_user_id INT NOT NULL,
receiver_user_id INT NOT NULL,
importe DECIMAL(10,2) NOT NULL,
transaction_date DATETIME NOT NULL,
currency_id INT NOT NULL,
CONSTRAINT fk_sender FOREIGN KEY (sender_user_id) REFERENCES usuario(user_id),
CONSTRAINT fk_receiver FOREIGN KEY (receiver_user_id) REFERENCES usuario(user_id),
CONSTRAINT fk_moneda FOREIGN KEY (currency_id) REFERENCES moneda(currency_id),
CONSTRAINT chek_importe_positivo CHECK (importe > 0)
);

-- Creaccion de INDEX para optmizar la busqueda de correo.

CREATE INDEX idx_usuario_correo
ON usuario(correo);

-- Creacion de INDEX para optmizar la busqueda de transaciones. 
CREATE INDEX idx_transaccion_sender_fecha
ON transaccion(sender_user_id, transaction_date);

-- Tarea plus Agergar la columna de fecha de creacion con ALTER TABLE--

ALTER TABLE usuario
ADD COLUMN fecha_creacion DATETIME
DEFAULT CURRENT_TIMESTAMP;


-- INSERTAR DATOS EN LA TABLA MONEDA----

INSERT INTO moneda
(currency_name, currency_symbol)
VALUES
('Peso Chileno', 'CLP'),
('Dólar Estadounidense', 'USD'),
('Euro', 'EUR'),
('Libra Esterlina', 'GBP'),
('Won surcoreano','KRW'),
('Yen Japones','JPY'),
('Franco Suizo', 'CHF'),
('Dolar Canadiense','CAD');


-- Insertar Datos en mi tabla usuarios---.

INSERT INTO usuario
(nombre,correo,contrasena,saldo,currency_id)

VALUES
('Fernanda Saavedra','Fernanda@gmail.com','1234',50000,1),
('Thomas Cofre','Tomi@gmail.com','a234',85000,2),
('Juan Perez','Juanpedro@gmail.com','9876',120000,1),
('Maria Martinez','mariam@gmail.com','7654','180000',7),
('Valentina Rojas','vale@gmail.com','5432','95000',6),
('Diego Mora', 'diego@gmail.com','654f','38000',5),
('Manuel Salazar', 'manu@gmail.com', '876e', '140000', 1 ),
('Jorge Alvarez', 'jorge@gmail.com', '456p', '300', 2);



-- TAREA PLUS INSERTAR 50 TRANSACIONES--

INSERT INTO transaccion
(sender_user_id, receiver_user_id, importe, transaction_date, currency_id)
VALUES
(1,2,15000,NOW(),1),
(2,3,8000,NOW(),2),
(3,4,12000,NOW(),3),
(4,5,6000,NOW(),4),
(5,6,20000,NOW(),5),
(6,7,4500,NOW(),6),
(7,8,9000,NOW(),7),
(8,1,7500,NOW(),8),
(1,3,13000,NOW(),1),
(2,4,2500,NOW(),2),
(3,5,9900,NOW(),3),
(4,6,17500,NOW(),4),
(5,7,11000,NOW(),5),
(6,8,3500,NOW(),6),
(7,1,27000,NOW(),7),
(8,2,5000,NOW(),8),
(1,4,14500,NOW(),1),
(2,5,6800,NOW(),2),
(3,6,21000,NOW(),3),
(4,7,7200,NOW(),4),
(5,8,4100,NOW(),5),
(6,1,9800,NOW(),6),
(7,2,13500,NOW(),7),
(8,3,5600,NOW(),8),
(1,5,19000,NOW(),1),
(2,6,8800,NOW(),2),
(3,7,7600,NOW(),3),
(4,8,14200,NOW(),4),
(5,1,3000,NOW(),5),
(6,2,22000,NOW(),6),
(7,3,6700,NOW(),7),
(8,4,15900,NOW(),8),
(1,6,9100,NOW(),1),
(2,7,12400,NOW(),2),
(3,8,7300,NOW(),3),
(4,1,5000,NOW(),4),
(5,2,18000,NOW(),5),
(6,3,6600,NOW(),6),
(7,4,8900,NOW(),7),
(8,5,27500,NOW(),8),
(1,7,11200,NOW(),1),
(2,8,4900,NOW(),2),
(3,1,15400,NOW(),3),
(4,2,8200,NOW(),4),
(5,3,9500,NOW(),5),
(6,4,10100,NOW(),6),
(7,5,13400,NOW(),7),
(8,6,6100,NOW(),8),
(1,8,17000,NOW(),1),
(2,1,7900,NOW(),2);

-- TAREA PLUS CREAR VIEW -----

CREATE VIEW top5_usuarios AS
SELECT user_id, nombre, saldo 
FROM usuario 
ORDER BY saldo DESC 
LIMIT 5; 

-- VER VISTA DE TOP 5---

SELECT *
FROM top5_usuarios;


-- ACTUALIZAR EL SALDO DE UN USUARIO--

UPDATE usuario
SET saldo= saldo -10000
WHERE user_id = 4;

UPDATE usuario 
SET saldo= saldo +10000
WHERE user_id = 2;

-- MUESTRAME EL SALDO ACTUALIZADO--

SELECT saldo, nombre 
FROM usuario 
WHERE user_id = 4;

SELECT saldo, nombre
FROM usuario 
WHERE user_id = 2;

-- IMPLEMENTAR UNA TRANSACCION--

START TRANSACTION;

UPDATE usuario
SET saldo = saldo -10000
WHERE user_id =1;

UPDATE usuario
SET saldo = saldo +10000
WHERE user_id =2;

INSERT INTO transaccion
(sender_user_id,receiver_user_id,importe,transaction_date,currency_id)
VALUES
(1,2,10000,NOW(),1);

COMMIT;

-- START TRANSACTION;
-- INSERT INTO transaccion
-- (sender_user_id,receiver_user_id,importe,transaction_date,currency_id)
-- VALUES
-- (20,2,5000,NOW(),1);
-- ROLLBACK;

SELECT @@autocommit;
SET autocommit = 0;

COMMIT; 


