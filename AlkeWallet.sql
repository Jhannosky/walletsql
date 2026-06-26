CREATE DATABASE IF NOT EXISTS AlkeWallet;
USE AlkeWallet;
CREATE TABLE usuario (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    saldo DECIMAL(12, 2) NOT NULL DEFAULT 0
);
CREATE TABLE moneda (
    currency_id INT AUTO_INCREMENT PRIMARY KEY,
    currency_name VARCHAR(50) NOT NULL,
    currency_symbol VARCHAR(10) NOT NULL
);
CREATE TABLE transaccion (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    sender_user_id INT NOT NULL,
    receiver_user_id INT NOT NULL,
    currency_id INT NOT NULL,
    importe DECIMAL(12, 2) NOT NULL,
    transaction_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (sender_user_id) REFERENCES usuario(user_id),
    FOREIGN KEY (receiver_user_id) REFERENCES usuario(user_id),
    FOREIGN KEY (currency_id) REFERENCES moneda(currency_id)
);
CREATE INDEX idx_usuario_correo ON usuario(correo);
CREATE INDEX idx_transaccion ON transaccion(sender_user_id, receiver_user_id);
INSERT INTO usuario(nombre, correo, password, saldo)
VALUES ('Juan Perez', 'juan@gmail.com', '1234', 500000),
    ('Maria Soto', 'maria@gmail.com', 'abcd', 350000),
    ('Pedro Rojas', 'pedro@gmail.com', 'pass', 700000);
INSERT INTO moneda(currency_name, currency_symbol)
VALUES ('Peso Chileno', 'CLP'),
    ('Dólar', 'USD'),
    ('Euro', 'EUR');
INSERT INTO transaccion(
        sender_user_id,
        receiver_user_id,
        currency_id,
        importe
    )
VALUES (1, 2, 1, 50000),
    (2, 3, 1, 25000),
    (3, 1, 2, 150);
SELECT u.nombre,
    m.currency_name
FROM usuario u
    JOIN transaccion t ON u.user_id = t.sender_user_id
    JOIN moneda m ON t.currency_id = m.currency_id
WHERE u.user_id = 1;
SELECT *
FROM transaccion;
SELECT *
FROM transaccion
WHERE sender_user_id = 1;
UPDATE usuario
SET correo = 'nuevo_correo@gmail.com'
WHERE user_id = 1;
DELETE FROM transaccion
WHERE transaction_id = 3;
SELECT u.nombre,
    t.importe,
    t.transaction_date
FROM usuario u
    JOIN transaccion t ON u.user_id = t.sender_user_id;
SELECT sender_user_id,
    COUNT(*) AS cantidad,
    SUM(importe) AS total
FROM transaccion
GROUP BY sender_user_id;
CREATE VIEW top5_saldos AS
SELECT nombre,
    saldo
FROM usuario
ORDER BY saldo DESC
LIMIT 5;
START TRANSACTION;
UPDATE usuario
SET saldo = saldo -50000
WHERE user_id = 1;
UPDATE usuario
SET saldo = saldo + 50000
WHERE user_id = 2;
COMMIT;
START TRANSACTION;
UPDATE usuario
SET saldo = saldo -1000000
WHERE user_id = 1;
ROLLBACK;
ALTER TABLE usuario
ADD fecha_creacion DATE;