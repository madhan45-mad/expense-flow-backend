
-- Expense Sharing Application Backend Design

CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE groups (
    group_id INT PRIMARY KEY AUTO_INCREMENT,
    group_name VARCHAR(100) NOT NULL,
    created_by INT,
    FOREIGN KEY (created_by) REFERENCES users(user_id)
);

CREATE TABLE group_members (
    group_id INT,
    user_id INT,
    PRIMARY KEY (group_id, user_id),
    FOREIGN KEY (group_id) REFERENCES groups(group_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE expenses (
    expense_id INT PRIMARY KEY AUTO_INCREMENT,
    group_id INT,
    paid_by INT,
    total_amount DECIMAL(10,2),
    split_type ENUM('EQUAL','EXACT','PERCENT'),
    description VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (group_id) REFERENCES groups(group_id),
    FOREIGN KEY (paid_by) REFERENCES users(user_id)
);

CREATE TABLE expense_splits (
    split_id INT PRIMARY KEY AUTO_INCREMENT,
    expense_id INT,
    user_id INT,
    amount DECIMAL(10,2),
    FOREIGN KEY (expense_id) REFERENCES expenses(expense_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE settlements (
    settlement_id INT PRIMARY KEY AUTO_INCREMENT,
    payer INT,
    receiver INT,
    amount DECIMAL(10,2),
    settled_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (payer) REFERENCES users(user_id),
    FOREIGN KEY (receiver) REFERENCES users(user_id)
);

CREATE VIEW balances AS
SELECT
    es.user_id AS owes_user,
    e.paid_by AS owed_to_user,
    SUM(es.amount) AS amount
FROM expenses e
JOIN expense_splits es ON e.expense_id = es.expense_id
WHERE es.user_id != e.paid_by
GROUP BY es.user_id, e.paid_by;
