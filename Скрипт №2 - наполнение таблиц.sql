INSERT INTO Branch(branch_id, branch_name, address, phone, working_hours) VALUES
(1, 'Центральное отделение', 'ул. Главная, 1', '+7-495-111-22-33', '09:00-18:00'),
(2, 'Северное отделение', 'ул. Северная, 5', '+7-495-222-33-44', '09:00-18:00');

INSERT INTO Employee(employee_id, last_name, first_name, middle_name, email, position, is_manager, branch_id) VALUES
(1, 'Иванов', 'Иван', 'Иванович', 'ivanov@mail.ru', 'Менеджер', TRUE, 1),
(2, 'Петров', 'Пётр', 'Петрович', 'petrov@mail.ru', 'Кассир', FALSE, 1),
(3, 'Сидорова', 'Мария', 'Александровна', 'sidorova@mail.ru', 'Кассир', FALSE, 2);

INSERT INTO Currency(currency_id, code, name) VALUES
(1, 'RUB', 'Российский рубль');

INSERT INTO Client(client_id, last_name, first_name, middle_name, phone, email, registration_date, preferred_branch_id) VALUES
(1, 'Кузнецов', 'Алексей', 'Сергеевич', '+7-900-111-22-33', 'alex@mail.ru', '2025-12-05', 1),
(2, 'Смирнова', 'Елена', 'Павловна', '+7-900-222-33-44', 'elena@mail.ru', '2025-12-10', 1),
(3, 'Новиков', 'Сергей', 'Игоревич', '+7-900-333-44-55', 'sergey@mail.ru', '2025-12-15', 1),
(4, 'Кириллова', 'Анна', 'Павловна', '+7-900-444-55-66', 'anna@mail.ru', '2025-12-20', 1),
(5, 'Морозов', 'Дмитрий', 'Сергеевич', '+7-900-555-66-77', 'dmitry@mail.ru', '2025-12-25', 1),
(6, 'Васильева', 'Ольга', 'Игоревна', '+7-900-666-77-88', 'olga@mail.ru', '2025-12-05', 2),
(7, 'Лебедев', 'Никита', 'Александрович', '+7-900-777-88-99', 'nikita@mail.ru', '2025-12-10', 2),
(8, 'Фролова', 'Мария', 'Павловна', '+7-900-888-99-00', 'maria@mail.ru', '2025-12-15', 2),
(9, 'Соколов', 'Иван', 'Дмитриевич', '+7-900-999-00-11', 'ivan@mail.ru', '2025-12-20', 2),
(10, 'Громова', 'Екатерина', 'Сергеевна', '+7-900-101-11-22', 'ekaterina@mail.ru', '2025-12-25', 2);

INSERT INTO Account(account_id, client_id, account_number, currency_id, created_date) VALUES
(1,1,'408178100000000001',1,'2025-12-06'),
(2,2,'408178100000000002',1,'2025-12-11'),
(3,3,'408178100000000003',1,'2025-12-16'),
(4,4,'408178100000000004',1,'2025-12-21'),
(5,5,'408178100000000005',1,'2025-12-26'),
(6,6,'408178100000000006',1,'2025-12-06'),
(7,7,'408178100000000007',1,'2025-12-11'),
(8,8,'408178100000000008',1,'2025-12-16'),
(9,9,'408178100000000009',1,'2025-12-21'),
(10,10,'408178100000000010',1,'2025-12-26');

INSERT INTO OrderStatus(status_id, status_name, description) VALUES
(1, 'Создана', 'Заявка создана'),
(2, 'В обработке', 'Заявка обрабатывается'),
(3, 'Завершена', 'Деньги выданы');

INSERT INTO CashOrder(order_id, client_id, account_id, branch_id, status_id, assigned_employee_id, amount, commission_amount, secret_code, created_date, planned_issue_date, actual_issue_date) VALUES
(1,1,1,1,3,2,5000,50,'JAN2026A','2026-01-05','2026-01-10','2026-01-10'),
(2,6,6,2,3,3,4000,40,'JAN2026B','2026-01-07','2026-01-12','2026-01-12'),
(3,2,2,1,3,2,6000,60,'FEB2026A','2026-02-05','2026-02-10','2026-02-10'),
(4,7,7,2,3,3,3000,30,'FEB2026B','2026-02-06','2026-02-11','2026-02-11'),
(5,3,3,1,3,2,7000,70,'MAR2026A','2026-03-01','2026-03-05','2026-03-05');

INSERT INTO AccountTransaction(transaction_id, account_id, order_id, transaction_type, debit_amount, credit_amount, transaction_date, reservation_expiration_date, created_by_employee_id, created_by_system) VALUES
(1,1,1,'списание',5000,0,'2026-01-10',NULL,2,FALSE),
(2,6,2,'списание',4000,0,'2026-01-12',NULL,3,FALSE),
(3,2,3,'списание',6000,0,'2026-02-10',NULL,2,FALSE),
(4,7,4,'списание',3000,0,'2026-02-11',NULL,3,FALSE),
(5,3,5,'списание',7000,0,'2026-03-05',NULL,2,FALSE);

INSERT INTO OrderStatusHistory(history_id, order_id, status_id, changed_at, changed_by_employee_id, changed_by_system, comment) VALUES
(1,1,3,'2026-01-10',2,FALSE,'Выдача наличных завершена'),
(2,2,3,'2026-01-12',3,FALSE,'Выдача наличных завершена'),
(3,3,3,'2026-02-10',2,FALSE,'Выдача наличных завершена'),
(4,4,3,'2026-02-11',3,FALSE,'Выдача наличных завершена'),
(5,5,3,'2026-03-05',2,FALSE,'Выдача наличных завершена');

INSERT INTO Receipt(receipt_id, order_id, issued_by_employee_id, issued_at, amount) VALUES
(1,1,2,'2026-01-10 10:00:00',5000),
(2,2,3,'2026-01-12 11:00:00',4000),
(3,3,3,'2026-02-10 09:30:00',6000),
(4,4,3,'2026-02-11 14:00:00',3000),
(5,5,2,'2026-03-05 12:00:00',7000);