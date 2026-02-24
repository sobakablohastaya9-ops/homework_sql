CREATE TABLE Branch (
    branch_id INT PRIMARY KEY,
    branch_name VARCHAR(100) NOT NULL,
    address VARCHAR(200),
    phone VARCHAR(20),
    working_hours VARCHAR(100)
);
CREATE TABLE Employee (
    employee_id INT PRIMARY KEY,
    last_name VARCHAR(100) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    middle_name VARCHAR(100),
    email VARCHAR(100),
    position VARCHAR(50),
    is_manager BOOLEAN DEFAULT FALSE,
    branch_id INT NOT NULL,
    FOREIGN KEY (branch_id) REFERENCES Branch(branch_id)
);
CREATE TABLE Client (
    client_id INT PRIMARY KEY,
    last_name VARCHAR(100) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    middle_name VARCHAR(100),
    phone VARCHAR(20),
    email VARCHAR(100),
    registration_date DATE,
    preferred_branch_id INT,
    FOREIGN KEY (preferred_branch_id) REFERENCES Branch(branch_id)
);
CREATE TABLE Currency (
    currency_id INT PRIMARY KEY,
    code VARCHAR(10) NOT NULL,
    name VARCHAR(50) NOT NULL
);
CREATE TABLE Account (
    account_id INT PRIMARY KEY,
    client_id INT NOT NULL,
    account_number VARCHAR(50) NOT NULL UNIQUE,
    currency_id INT NOT NULL,
    created_date DATE,
    FOREIGN KEY (client_id) REFERENCES Client(client_id),
    FOREIGN KEY (currency_id) REFERENCES Currency(currency_id)
);
CREATE TABLE OrderStatus (
    status_id INT PRIMARY KEY,
    status_name VARCHAR(50) NOT NULL,
    description VARCHAR(200)
);
CREATE TABLE CashOrder (
    order_id INT PRIMARY KEY,
    client_id INT NOT NULL,
    account_id INT NOT NULL,
    branch_id INT NOT NULL,
    status_id INT NOT NULL,
    assigned_employee_id INT,
    amount DECIMAL(15,2) NOT NULL,
    commission_amount DECIMAL(15,2),
    secret_code VARCHAR(50),
    created_date DATE,
    planned_issue_date DATE,
    actual_issue_date DATE,
    FOREIGN KEY (client_id) REFERENCES Client(client_id),
    FOREIGN KEY (account_id) REFERENCES Account(account_id),
    FOREIGN KEY (branch_id) REFERENCES Branch(branch_id),
    FOREIGN KEY (status_id) REFERENCES OrderStatus(status_id),
    FOREIGN KEY (assigned_employee_id) REFERENCES Employee(employee_id)
);
CREATE TABLE AccountTransaction (
    transaction_id INT PRIMARY KEY,
    account_id INT NOT NULL,
    order_id INT,
    transaction_type VARCHAR(50) NOT NULL,
    debit_amount DECIMAL(15,2),
    credit_amount DECIMAL(15,2),
    transaction_date DATE,
    reservation_expiration_date DATE,
    related_transaction_id INT,
    created_by_employee_id INT,
    created_by_client_id INT,
    created_by_system BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (account_id) REFERENCES Account(account_id),
    FOREIGN KEY (order_id) REFERENCES CashOrder(order_id),
    FOREIGN KEY (related_transaction_id) REFERENCES AccountTransaction(transaction_id),
    FOREIGN KEY (created_by_employee_id) REFERENCES Employee(employee_id),
    FOREIGN KEY (created_by_client_id) REFERENCES Client(client_id)
);
CREATE TABLE OrderStatusHistory (
    history_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    status_id INT NOT NULL,
    changed_at DATE,
    changed_by_employee_id INT,
    changed_by_client_id INT,
    changed_by_system BOOLEAN DEFAULT FALSE,
    reason_type VARCHAR(50),
    reason_code VARCHAR(50),
    comment VARCHAR(200),
    FOREIGN KEY (order_id) REFERENCES CashOrder(order_id),
    FOREIGN KEY (status_id) REFERENCES OrderStatus(status_id),
    FOREIGN KEY (changed_by_employee_id) REFERENCES Employee(employee_id),
    FOREIGN KEY (changed_by_client_id) REFERENCES Client(client_id)
);
CREATE TABLE Receipt (
    receipt_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    issued_by_employee_id INT,
    issued_at TIMESTAMP,
    amount DECIMAL(15,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES CashOrder(order_id),
    FOREIGN KEY (issued_by_employee_id) REFERENCES Employee(employee_id)
);