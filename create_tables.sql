CREATE EXTENSION IF NOT EXISTS btree_gist;

CREATE TABLE department(
  department_id INT PRIMARY KEY,
  department_name VARCHAR (50) NOT NULL UNIQUE,
  manager_id INT NULL,
  location VARCHAR(100)
  );

CREATE TABLE employees (
  employee_id INT PRIMARY KEY,
  full_name VARCHAR (50) NOT NULL,
  email VARCHAR (50) UNIQUE,
  hire_date DATE NOT NULL,
  date_of_birth DATE NOT NULL,
  iin CHAR(12) UNIQUE NOT NULL,
  manager_id INT REFERENCES employees(employee_id),
  department_id INT REFERENCES department (department_id)
  );

ALTER TABLE employees
ADD CONSTRAINT chk_employee_dates
CHECK (
    date_of_birth < hire_date
);

ALTER TABLE employees
ADD CONSTRAINT chk_no_self_manager
CHECK (manager_id IS NULL OR manager_id <> employee_id);

ALTER TABLE department
ADD CONSTRAINT department_manager
FOREIGN KEY (manager_id) REFERENCES employees(employee_id);

CREATE TABLE employee_salary_history(
  employee_salary_history_id INT PRIMARY KEY,
  amount DECIMAL (12,2) NOT NULL,
  currency CHAR(3) DEFAULT 'KZT',
  pay_frequency    VARCHAR(20) NOT NULL,
  effective_from DATE NOT NULL,
  effective_to DATE NULL,
  change_salary_reason VARCHAR(100),
  employee_id INT NOT NULL REFERENCES employees (employee_id),
  UNIQUE (employee_salary_history_id, employee_id),
  CONSTRAINT check_employee_salary_history CHECK (effective_to IS NULL OR effective_to >= effective_from),
  CHECK (amount > 0),
  EXCLUDE USING gist (
   employee_id WITH =,
   daterange(  effective_from, effective_to, '[]') WITH &&)
  );

CREATE INDEX idx_salaries_employees_dates ON employee_salary_history (employee_id, effective_from,effective_to);

CREATE TABLE positions(
  position_id INT PRIMARY KEY,
  title VARCHAR(100) NOT NULL,
  department_id INT NOT NULL REFERENCES department (department_id)
  );

CREATE TABLE employee_positions_history(
  employee_positions_history_id INT PRIMARY KEY,
  employee_id INT NOT NULL REFERENCES employees (employee_id),
  position_id INT NOT NULL REFERENCES positions (position_id),
  job_start_date DATE NOT NULL,
  job_end_date DATE NULL,
  change_position_reason VARCHAR(100),
  UNIQUE (employee_positions_history_id, employee_id),
  CONSTRAINT check_positions_history CHECK (job_end_date IS NULL OR job_end_date >= job_start_date),
  EXCLUDE USING gist (
   employee_id WITH =,
   daterange(  job_start_date, job_end_date, '[]') WITH &&)
  );

CREATE TABLE employee_tax_history(
  employee_tax_history_id INT PRIMARY KEY,
  employee_id INT NOT NULL REFERENCES employees (employee_id),
  tax_code VARCHAR(40) NOT NULL,
  tax_rate DECIMAL (5,4) NULL,
  effective_from DATE NOT NULL,
  effective_to DATE NULL,
  UNIQUE (employee_tax_history_id, employee_id),
  CONSTRAINT check_tax_history CHECK (effective_to IS NULL OR effective_to >= effective_from),
  EXCLUDE USING gist (
   employee_id WITH =,
   daterange(  effective_from, effective_to, '[]') WITH &&)
  );

ALTER TABLE employee_tax_history ADD CONSTRAINT check_tax_negative CHECK (tax_rate IS NULL OR tax_rate BETWEEN 0 AND 1);

CREATE TABLE payroll_items(
  payroll_item_id INT PRIMARY KEY,
  employee_id INT NOT NULL REFERENCES employees (employee_id),
  period_start DATE NOT NULL,
  period_end DATE NOT NULL,
  currency CHAR(3) NOT NULL DEFAULT 'KZT',
  gross_pay DECIMAL (12,2) NOT NULL,
  tax_withheld DECIMAL (12,2) NOT NULL,
  net_pay DECIMAL (12,2) NOT NULL,
  employee_salary_history_id INT NOT NULL,
  employee_tax_history_id INT NOT NULL,
  employee_positions_history_id INT NOT NULL,
  FOREIGN KEY (employee_salary_history_id, employee_id) REFERENCES employee_salary_history (employee_salary_history_id, employee_id),
  FOREIGN KEY (employee_tax_history_id, employee_id) REFERENCES employee_tax_history (employee_tax_history_id, employee_id),
  FOREIGN KEY (employee_positions_history_id, employee_id) REFERENCES employee_positions_history (employee_positions_history_id, employee_id),
  CONSTRAINT chk_tax_pay CHECK (gross_pay-tax_withheld=net_pay),
  CONSTRAINT check_payroll_date CHECK (period_end >= period_start)
  );

ALTER TABLE payroll_items
ADD CONSTRAINT check_payroll_negative CHECK (gross_pay >= 0 AND tax_withheld >= 0 AND net_pay>=0 AND tax_withheld <= gross_pay);
