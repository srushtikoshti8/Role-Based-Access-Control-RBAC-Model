-- Create roles
CREATE ROLE admin_role;
CREATE ROLE editor_role;
CREATE ROLE viewer_role;

-- Create users and assign them to roles
CREATE USER 'admin_user'@'localhost' IDENTIFIED BY 'admin_password';
GRANT admin_role TO 'admin_user'@'localhost';

CREATE USER 'editor_user'@'localhost' IDENTIFIED BY 'editor_password';
GRANT editor_role TO 'editor_user'@'localhost';

CREATE USER 'viewer_user'@'localhost' IDENTIFIED BY 'viewer_password';
GRANT viewer_role TO 'viewer_user'@'localhost';


-- To grant privileges to Admin
GRANT ALL PRIVILEGES ON [database_name].products TO admin_role;

-- To grant privileges to editor
GRANT SELECT, INSERT, UPDATE ON [database_name].products TO editor_role;

-- To grant privileges to viewer
GRANT SELECT ON [database_name].products TO viewer_role;




--to connect as admin
mysql -u admin_user -p admin_password

SELECT * FROM products;

INSERT INTO products (id, name, price) VALUES (1, 'Laptop', 1200);
Query OK, 1 row affected

UPDATE products SET price = 1150 WHERE name = 'Laptop';
Query OK, 1 row affected.

DELETE FROM products WHERE name = 'Laptop';
Query OK, 1 row affected

REVOKE DELETE ON products FROM editor_role;
Query OK, 0 rows affected




--to connect as editor

SELECT * FROM products;

INSERT INTO products (id, name, price) VALUES (2, 'Mouse', 25);
Query OK, 1 row affected

UPDATE products SET price = 20 WHERE name = 'Mouse';
Query OK, 1 row affected

DELETE FROM products WHERE name = 'Mouse';
ERROR 1142 (42000): DELETE command denied to user 'editor_user'@'localhost' for table 'products'



-- To connect as viewer

SELECT * FROM products;

INSERT INTO products (id, name, price) VALUES (3, 'Keyboard', 75);
ERROR 1142 (42000): INSERT command denied...

UPDATE products SET price = 70 WHERE name = 'Keyboard';
ERROR 1142 (42000): UPDATE command denied... 

DELETE FROM products WHERE name = 'Keyboard';
ERROR 1142 (42000): DELETE command denied...