DROP DATABASE IF EXISTS company;
CREATE DATABASE company;
USE company;

CREATE TABLE department (
  department_id   INT NOT NULL,
  department_name VARCHAR(30) NOT NULL,
  city            VARCHAR(30) NOT NULL,
  street          VARCHAR(40) NOT NULL,
  building_no     INT(3) NOT NULL,
  PRIMARY KEY (department_id)
);

CREATE TABLE employee (
  employee_id     INT NOT NULL,
  user_name       VARCHAR(30) NOT NULL,
  first_name      VARCHAR(30) NOT NULL,
  last_name       VARCHAR(30) NOT NULL,
  position        VARCHAR(15) NOT NULL,
  employment_date DATE NOT NULL,
  department_id   INT,
  manager_id      INT,
  rate            FLOAT NOT NULL,
  bonus           FLOAT,
  PRIMARY KEY (employee_id)
);

CREATE TABLE customer (
  customer_id  INT NOT NULL,
  first_name   VARCHAR(30) NOT NULL,
  last_name    VARCHAR(30) NOT NULL,
  genger       VARCHAR(1),
  birth_date   DATE,
  phone_number INT NOT NULL,
  email        VARCHAR(50),
  discount     INT(2),
  PRIMARY KEY (customer_id)
);

CREATE TABLE product (
  product_id          INT NOT NULL,
  product_name        VARCHAR(40) NOT NULL,
  product_description VARCHAR(150),
  category            VARCHAR(15) NOT NULL,
  manufacture         VARCHAR(30) NOT NULL,
  product_type        VARCHAR(15),
  amount              INT NOT NULL,
  price               FLOAT NOT NULL,
  PRIMARY KEY (product_id)
);

CREATE TABLE orders (
  orders_id          INT NOT NULL,
  employee_id        INT NOT NULL,
  product_id         INT NOT NULL,
  customer_id        INT,
  transaction_type   INT NOT NULL,
  transaction_moment DATETIME NOT NULL,
  amount             INT NOT NULL,
  PRIMARY KEY (orders_id)
);

ALTER TABLE employee ADD CONSTRAINT employee_fk0 FOREIGN KEY (department_id) REFERENCES department(department_id);
ALTER TABLE employee ADD CONSTRAINT employee_fk1 FOREIGN KEY (manager_id)    REFERENCES employee(employee_id);
ALTER TABLE orders   ADD CONSTRAINT orders_fk0   FOREIGN KEY (employee_id)   REFERENCES employee(employee_id);
ALTER TABLE orders   ADD CONSTRAINT orders_fk1   FOREIGN KEY (product_id)    REFERENCES product(product_id);
ALTER TABLE orders   ADD CONSTRAINT orders_fk2   FOREIGN KEY (customer_id)   REFERENCES customer(customer_id);

CREATE TABLE IF NOT EXISTS invoice (
  invoice_id         BIGINT(15) NOT NULL,
  employee_id        INT,
  customer_id        INT,
  payment_method     INT NOT NULL,
  transaction_moment DATETIME NOT NULL,
  status             VARCHAR(10) NOT NULL
);

ALTER TABLE orders ADD invoice_id BIGINT(15) NOT NULL;
ALTER TABLE orders ADD order_datetime DATETIME NOT NULL;
ALTER TABLE orders ADD quantity INT NOT NULL;
ALTER TABLE orders DROP COLUMN transaction_type;
ALTER TABLE orders DROP COLUMN transaction_moment;
ALTER TABLE orders DROP COLUMN amount;

ALTER TABLE customer MODIFY phone_number BIGINT(15) NOT NULL;
ALTER TABLE employee MODIFY position VARCHAR(30);

ALTER TABLE department MODIFY street VARCHAR(50);
ALTER TABLE department MODIFY building_no INT(4);

ALTER TABLE invoice ADD PRIMARY KEY (invoice_id);

ALTER TABLE orders DROP FOREIGN KEY orders_fk0;
ALTER TABLE orders DROP FOREIGN KEY orders_fk2;
ALTER TABLE orders ADD CONSTRAINT orders_fk3 FOREIGN KEY (invoice_id) REFERENCES invoice(invoice_id);
ALTER TABLE invoice ADD CONSTRAINT invoice_fk0 FOREIGN KEY (employee_id) REFERENCES employee(employee_id);
ALTER TABLE invoice ADD CONSTRAINT invoice_fk1 FOREIGN KEY (customer_id) REFERENCES customer(customer_id);
ALTER TABLE orders DROP COLUMN employee_id;
ALTER TABLE orders DROP COLUMN customer_id;

ALTER TABLE department ALTER city SET DEFAULT 'Lviv';
ALTER TABLE employee ADD UNIQUE (user_name);
