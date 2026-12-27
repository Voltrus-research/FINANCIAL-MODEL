
INSERT INTO department
(department_id, department_name, manager_id, location)
VALUES
(1, 'Engineering', 101, 'Astana'),
(2, 'Finance', 104, 'Astana'),
(3, 'Human Resources', 105, 'Astana');

INSERT INTO employees
(employee_id, full_name, email, hire_date,
 date_of_birth, iin, manager_id, department_id)
VALUES
(101, 'Alex Morgan', 'alex@northstar.kz',
 '2022-01-10', '1988-04-12', '880412300001', NULL, 1),

(102, 'Daniel Kim', 'daniel@northstar.kz',
 '2023-03-15', '1995-08-21', '950821300002', 101, 1),

(103, 'Sarah Chen', 'sarah@northstar.kz',
 '2024-06-01', '1998-02-11', '980211300003', 101, 1),

(104, 'Michael Brown', 'michael@northstar.kz',
 '2021-09-01', '1985-11-05', '851105300004', NULL, 2),

(105, 'Emily Wilson', 'emily@northstar.kz',
 '2022-05-20', '1990-07-18', '900718300005', NULL, 3);

-- 3. POSITIONS

INSERT INTO positions
(position_id, title, department_id)
VALUES
(1, 'Engineering Manager', 1),
(2, 'Software Engineer', 1),
(3, 'Junior Software Engineer', 1),
(4, 'Finance Manager', 2),
(5, 'HR Manager', 3);

-- 4. SALARY HISTORY

INSERT INTO employee_salary_history
(employee_salary_history_id, amount, currency,
 pay_frequency, effective_from, effective_to,
 change_salary_reason, employee_id)
VALUES
(1, 900000, 'KZT', 'MONTHLY',
 '2022-01-10', NULL, 'Initial salary', 101),

(2, 450000, 'KZT', 'MONTHLY',
 '2023-03-15', '2024-12-31', 'Initial salary', 102),

(3, 550000, 'KZT', 'MONTHLY',
 '2025-01-01', NULL, 'Annual salary increase', 102),

(4, 350000, 'KZT', 'MONTHLY',
 '2024-06-01', '2025-05-31', 'Initial salary', 103),

(5, 420000, 'KZT', 'MONTHLY',
 '2025-06-01', NULL, 'Performance increase', 103),

(6, 1000000, 'KZT', 'MONTHLY',
 '2021-09-01', NULL, 'Initial salary', 104),

(7, 650000, 'KZT', 'MONTHLY',
 '2022-05-20', NULL, 'Initial salary', 105);

-- 5. POSITION HISTORY

INSERT INTO employee_positions_history
(employee_positions_history_id, employee_id,
 position_id, job_start_date, job_end_date,
 change_position_reason)
VALUES
(1, 101, 1, '2022-01-10', NULL, 'Initial appointment'),

(2, 102, 3, '2023-03-15', '2024-12-31',
 'Initial appointment'),

(3, 102, 2, '2025-01-01', NULL,
 'Promotion'),

(4, 103, 3, '2024-06-01', NULL,
 'Initial appointment'),

(5, 104, 4, '2021-09-01', NULL,
 'Initial appointment'),

(6, 105, 5, '2022-05-20', NULL,
 'Initial appointment');

-- 6. TAX HISTORY

INSERT INTO employee_tax_history
(employee_tax_history_id, employee_id,
 tax_code, tax_rate, effective_from, effective_to)
VALUES
(1, 101, 'STANDARD', 0.1000, '2022-01-10', NULL),
(2, 102, 'STANDARD', 0.1000, '2023-03-15', NULL),
(3, 103, 'STANDARD', 0.1000, '2024-06-01', NULL),
(4, 104, 'STANDARD', 0.1000, '2021-09-01', NULL),
(5, 105, 'STANDARD', 0.1000, '2022-05-20', NULL);

-- 7. PAYROLL ITEMS
-- January 2026 payroll

INSERT INTO payroll_items
(payroll_item_id, employee_id, period_start, period_end,
 gross_pay, tax_withheld, net_pay,
 employee_salary_history_id,
 employee_tax_history_id,
 employee_positions_history_id)
VALUES
(1, 101, '2026-01-01', '2026-01-31',
 900000, 90000, 810000, 1, 1, 1),

(2, 102, '2026-01-01', '2026-01-31',
 550000, 55000, 495000, 3, 2, 3),

(3, 103, '2026-01-01', '2026-01-31',
 420000, 42000, 378000, 5, 3, 4),

(4, 104, '2026-01-01', '2026-01-31',
 1000000, 100000, 900000, 6, 4, 5),

(5, 105, '2026-01-01', '2026-01-31',
 650000, 65000, 585000, 7, 5, 6);
