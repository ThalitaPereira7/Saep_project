
CREATE DATABASE IF NOT EXISTS saep_db DEFAULT CHARACTER SET utf8;
USE saep_db;


CREATE TABLE auth_user (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(150) UNIQUE NOT NULL,
    first_name VARCHAR(150),
    last_name VARCHAR(150),
    email VARCHAR(254) UNIQUE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    date_joined DATETIME NOT NULL
) DEFAULT CHARSET=utf8;

CREATE TABLE products_product (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    sku VARCHAR(100) NULL, 
    description TEXT NULL, 
    quantity INTEGER NOT NULL DEFAULT 0, 
    min_quantity INTEGER NOT NULL DEFAULT 0, 
    created_at DATETIME NOT NULL
) DEFAULT CHARSET=utf8;

CREATE TABLE products_stockmovement (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    product_id BIGINT NOT NULL,
    movement_type VARCHAR(3) NOT NULL,
    amount INTEGER NOT NULL,
    notes TEXT NULL,
    created_at DATETIME NOT NULL,
    performed_by_id INT NULL, 
    

    FOREIGN KEY (product_id) REFERENCES products_product(id) ON DELETE CASCADE,
    FOREIGN KEY (performed_by_id) REFERENCES auth_user(id) ON DELETE SET NULL 
) DEFAULT CHARSET=utf8;


INSERT INTO auth_user (id, username, first_name, date_joined) VALUES
(1, 'estoquista', 'Carlos', NOW()),
(2, 'coordenadora', 'Ana', NOW());


INSERT INTO products_product (id, name, sku, quantity, min_quantity, created_at) VALUES
(101, 'Parafusadeira Elétrica 12V', 'PE12001', 350, 80, NOW()),
(102, 'Trena de Aço 5m', 'TA5002', 900, 200, NOW()),
(103, 'Chave Inglesa Ajustável 10"', 'CIA1003', 150, 60, NOW());



INSERT INTO products_stockmovement (product_id, movement_type, amount, performed_by_id, notes, created_at) VALUES

(101, 'IN', 350, 1, 'Entrada do lote inicial — Fornecedor Ferramax', NOW()),
(101, 'OUT', 40, 2, 'Distribuição para manutenção preventiva', NOW()),

(102, 'IN', 900, 1, 'Compra de estoque — Fornecedor MedTools', NOW()),

(103, 'IN', 150, 2, 'Entrada inicial — Kit de ferramentas', NOW());