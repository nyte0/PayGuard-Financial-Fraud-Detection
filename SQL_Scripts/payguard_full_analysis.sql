CREATE DATABASE payguard;
USE payguard;

CREATE TABLE customers(
customer_id INT AUTO_INCREMENT PRIMARY KEY ,
customer_name VARCHAR(100) NOT NULL,
email VARCHAR(150)  NOT NULL UNIQUE,
phone VARCHAR(15),
registration_date DATETIME DEFAULT CURRENT_TIMESTAMP,
customer_status VARCHAR(20) DEFAULT 'Active'
);

CREATE TABLE accounts(
account_id INT AUTO_INCREMENT PRIMARY KEY,
customer_id INT NOT NULL,
account_number VARCHAR(25) NOT NULL UNIQUE,
account_type VARCHAR(30) NOT NULL,
balance DECIMAL(15,2) NOT NULL DEFAULT 0.00,
account_status VARCHAR(20) DEFAULT 'Active',
created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
CONSTRAINT fk_accounts_customers
FOREIGN KEY (customer_id)
	REFERENCES customers(customer_id),
CHECK (balance >= 0)
);

CREATE TABLE merchants (
merchent_id INT AUTO_INCREMENT PRIMARY KEY,
merchant_name VARCHAR(120) NOT NULL,
merchant_category VARCHAR(60),
merchant_status VARCHAR(20) DEFAULT 'Active',
registered_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE locations (
    location_id INT AUTO_INCREMENT PRIMARY KEY,
    city VARCHAR(80) NOT NULL,
    state VARCHAR(80),
    country VARCHAR(80) DEFAULT 'India',
    postal_code VARCHAR(10)
);

CREATE TABLE transactions (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    sender_account_id INT,
    receiver_account_id INT,
    transaction_type VARCHAR(20) NOT NULL,
    amount DECIMAL(15,2) NOT NULL,
    transaction_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    transaction_status VARCHAR(20) NOT NULL DEFAULT 'Pending',
    merchant_id INT,
    location_id INT,

    CONSTRAINT fk_transactions_sender
        FOREIGN KEY (sender_account_id)
        REFERENCES accounts(account_id),

    CONSTRAINT fk_transactions_receiver
        FOREIGN KEY (receiver_account_id)
        REFERENCES accounts(account_id),

    CONSTRAINT fk_transactions_merchant
        FOREIGN KEY (merchant_id)
        REFERENCES merchants(merchant_id),

    CONSTRAINT fk_transactions_location
        FOREIGN KEY (location_id)
        REFERENCES locations(location_id),

    CHECK (amount > 0),

    CHECK (transaction_type IN ('Deposit', 'Withdrawal', 'Transfer')),

    CHECK (transaction_status IN ('Successful', 'Failed', 'Pending')),

    CHECK (
        (transaction_type = 'Deposit'
            AND sender_account_id IS NULL
            AND receiver_account_id IS NOT NULL)
        OR
        (transaction_type = 'Withdrawal'
            AND sender_account_id IS NOT NULL
            AND receiver_account_id IS NULL)
        OR
        (transaction_type = 'Transfer'
            AND sender_account_id IS NOT NULL
            AND receiver_account_id IS NOT NULL
            AND sender_account_id <> receiver_account_id)
    )
);

CREATE TABLE fraud_alerts (
    alert_id INT AUTO_INCREMENT PRIMARY KEY,
    transaction_id INT NOT NULL,
    rule_code VARCHAR(30) NOT NULL,
    risk_level VARCHAR(20) NOT NULL,
    alert_reason VARCHAR(255) NOT NULL,
    alert_status VARCHAR(30) DEFAULT 'Open',
    detected_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_alerts_transactions
        FOREIGN KEY (transaction_id)
        REFERENCES transactions(transaction_id),

    CHECK (risk_level IN ('Low', 'Medium', 'High')),

    CHECK (
        alert_status IN ('Open', 'Under Review', 'Resolved')
    )
);

CREATE TABLE investigations (
    investigation_id INT AUTO_INCREMENT PRIMARY KEY,
    alert_id INT NOT NULL,
    reviewer_name VARCHAR(100),
    investigation_status VARCHAR(30) DEFAULT 'Pending',
    investigation_result VARCHAR(30),
    investigation_notes TEXT,
    investigated_at DATETIME,

    CONSTRAINT fk_investigations_alerts
        FOREIGN KEY (alert_id)
        REFERENCES fraud_alerts(alert_id),

    CHECK (
        investigation_status IN ('Pending', 'In Progress', 'Completed')
    ),

    CHECK (
        investigation_result IS NULL
        OR investigation_result IN (
            'Legitimate',
            'Confirmed Fraud',
            'Inconclusive'
        )
    )
);


INSERT INTO customers
(customer_name, email, phone)
VALUES
('Aarav Sharma', 'aarav@gmail.com', '9876500001'),
('Priya Verma', 'priya@gmail.com', '9876500002'),
('Rahul Mehta', 'rahul@gmail.com', '9876500003'),
('Ananya Singh', 'ananya@gmail.com', '9876500004'),
('Rohan Gupta', 'rohan@gmail.com', '9876500005'),
('Sneha Patel', 'sneha@gmail.com', '9876500006'),
('Vikram Reddy', 'vikram@gmail.com', '9876500007'),
('Ishita Das', 'ishita@gmail.com', '9876500008'),
('Arjun Nair', 'arjun@gmail.com', '9876500009'),
('Kavya Iyer', 'kavya@gmail.com', '9876500010'),
('Aditya Joshi', 'aditya@gmail.com', '9876500011'),
('Meera Kapoor', 'meera@gmail.com', '9876500012'),
('Karan Malhotra', 'karan@gmail.com', '9876500013'),
('Diya Shah', 'diya@gmail.com', '9876500014'),
('Siddharth Rao', 'siddharth@gmail.com', '9876500015'),
('Pooja Mishra', 'pooja@gmail.com', '9876500016'),
('Nikhil Kumar', 'nikhil@gmail.com', '9876500017'),
('Riya Banerjee', 'riya@gmail.com', '9876500018'),
('Varun Chawla', 'varun@gmail.com', '9876500019'),
('Tanya Roy', 'tanya@gmail.com', '9876500020');


INSERT INTO accounts
(customer_id, account_number, account_type, balance, account_status)
VALUES
(1, 'PG100001', 'Savings', 85000.00, 'Active'),
(2, 'PG100002', 'Savings', 42000.00, 'Active'),
(3, 'PG100003', 'Current', 250000.00, 'Active'),
(4, 'PG100004', 'Savings', 12000.00, 'Active'),
(5, 'PG100005', 'Savings', 67000.00, 'Active'),
(6, 'PG100006', 'Current', 180000.00, 'Active'),
(7, 'PG100007', 'Savings', 9500.00, 'Active'),
(8, 'PG100008', 'Savings', 53000.00, 'Active'),
(9, 'PG100009', 'Current', 320000.00, 'Active'),
(10, 'PG100010', 'Savings', 28000.00, 'Active'),
(11, 'PG100011', 'Savings', 110000.00, 'Active'),
(12, 'PG100012', 'Current', 450000.00, 'Active'),
(13, 'PG100013', 'Savings', 76000.00, 'Active'),
(14, 'PG100014', 'Savings', 15000.00, 'Active'),
(15, 'PG100015', 'Current', 210000.00, 'Active'),
(16, 'PG100016', 'Savings', 39000.00, 'Active'),
(17, 'PG100017', 'Savings', 62000.00, 'Active'),
(18, 'PG100018', 'Current', 135000.00, 'Active'),
(19, 'PG100019', 'Savings', 88000.00, 'Active'),
(20, 'PG100020', 'Savings', 24000.00, 'Active'),
(1, 'PG100021', 'Current', 350000.00, 'Active'),
(3, 'PG100022', 'Savings', 18000.00, 'Active'),
(5, 'PG100023', 'Current', 95000.00, 'Active'),
(10, 'PG100024', 'Current', 125000.00, 'Active'),
(15, 'PG100025', 'Savings', 56000.00, 'Active');
SELECT * FROM accounts;

INSERT INTO merchants
(merchant_name, merchant_category)
VALUES
('Amazon India', 'E-commerce'),
('Flipkart', 'E-commerce'),
('BigBasket', 'Groceries'),
('Swiggy', 'Food Delivery'),
('Zomato', 'Food Delivery'),
('Reliance Digital', 'Electronics'),
('Croma', 'Electronics'),
('Myntra', 'Fashion'),
('MakeMyTrip', 'Travel'),
('IRCTC', 'Travel'),
('Apollo Pharmacy', 'Healthcare'),
('DMart', 'Retail'),
('Uber India', 'Transportation'),
('Ola Cabs', 'Transportation'),
('Netflix', 'Entertainment');
SELECT * FROM merchants;

INSERT INTO locations
(city, state, country, postal_code)
VALUES
('Mumbai', 'Maharashtra', 'India', '400001'),
('Delhi', 'Delhi', 'India', '110001'),
('Bengaluru', 'Karnataka', 'India', '560001'),
('Hyderabad', 'Telangana', 'India', '500001'),
('Kolkata', 'West Bengal', 'India', '700001'),
('Chennai', 'Tamil Nadu', 'India', '600001'),
('Pune', 'Maharashtra', 'India', '411001'),
('Jaipur', 'Rajasthan', 'India', '302001'),
('Ahmedabad', 'Gujarat', 'India', '380001'),
('Lucknow', 'Uttar Pradesh', 'India', '226001'),
('Bhopal', 'Madhya Pradesh', 'India', '462001'),
('Patna', 'Bihar', 'India', '800001'),
('Ranchi', 'Jharkhand', 'India', '834001'),
('Jamshedpur', 'Jharkhand', 'India', '831001'),
('Surat', 'Gujarat', 'India', '395001'),
('Indore', 'Madhya Pradesh', 'India', '452001'),
('Kochi', 'Kerala', 'India', '682001'),
('Chandigarh', 'Chandigarh', 'India', '160001'),
('Guwahati', 'Assam', 'India', '781001'),
('Nagpur', 'Maharashtra', 'India', '440001');

ALTER TABLE transactions
ADD COLUMN synthetic_fraud_label VARCHAR(20)
DEFAULT 'Legitimate';

SELECT COUNT(*) AS total_customers FROM customers;
SELECT COUNT(*) AS total_accounts FROM accounts;
SELECT COUNT(*) AS total_merchants FROM merchants;
SELECT COUNT(*) AS total_locations FROM locations;


USE payguard;

DELIMITER //

CREATE PROCEDURE generate_transactions()
BEGIN
    DECLARE i INT DEFAULT 1;
    DECLARE v_sender INT;
    DECLARE v_receiver INT;
    DECLARE v_type VARCHAR(20);
    DECLARE v_amount DECIMAL(15,2);
    DECLARE v_merchant INT;
    DECLARE v_location INT;

    WHILE i <= 2000 DO

        SET v_type = ELT(
            FLOOR(1 + RAND() * 3),
            'Deposit', 'Withdrawal', 'Transfer'
        );

        SET v_sender = FLOOR(1 + RAND() * 25);
        SET v_receiver = FLOOR(1 + RAND() * 25);

        WHILE v_sender = v_receiver DO
            SET v_receiver = FLOOR(1 + RAND() * 25);
        END WHILE;

        SET v_amount = ROUND(100 + RAND() * 49900, 2);
        SET v_merchant = FLOOR(1 + RAND() * 15);
        SET v_location = FLOOR(1 + RAND() * 20);

        INSERT INTO transactions (
            sender_account_id,
            receiver_account_id,
            transaction_type,
            amount,
            transaction_date,
            transaction_status,
            merchant_id,
            location_id,
            synthetic_fraud_label
        )
        VALUES (
            CASE
                WHEN v_type = 'Deposit' THEN NULL
                ELSE v_sender
            END,
            CASE
                WHEN v_type = 'Withdrawal' THEN NULL
                ELSE v_receiver
            END,
            v_type,
            v_amount,
            DATE_SUB(
                NOW(),
                INTERVAL FLOOR(RAND() * 90) DAY
            ),
            CASE
                WHEN RAND() < 0.95 THEN 'Successful'
                WHEN RAND() < 0.50 THEN 'Failed'
                ELSE 'Pending'
            END,
            v_merchant,
            v_location,
            'Legitimate'
        );

        SET i = i + 1;

    END WHILE;
END //

DELIMITER ;

CALL generate_transactions();
SELECT COUNT(*) AS total_transactions
FROM transactions;

SELECT transaction_type, COUNT(*) AS total
FROM transactions
GROUP BY transaction_type;

SELECT * FROM transactions
LIMIT 20;

ALTER TABLE transactions
ADD COLUMN synthetic_fraud_scenario VARCHAR(50) DEFAULT NULL;

UPDATE transactions
SET
    amount = 250000.00,
    synthetic_fraud_label = 'Fraud',
    synthetic_fraud_scenario = 'High Value'
WHERE transaction_id IN (10, 50, 100, 150, 200);

SELECT
    transaction_id,
    amount,
    synthetic_fraud_label,
    synthetic_fraud_scenario
FROM transactions
WHERE synthetic_fraud_label = 'Fraud';

UPDATE transactions
SET
    transaction_type = 'Withdrawal',
    sender_account_id = 1,
    receiver_account_id = NULL,
    amount = 4500.00,
    transaction_date = NOW(),
    transaction_status = 'Successful',
    synthetic_fraud_label = 'Fraud',
    synthetic_fraud_scenario = 'Rapid Transactions'
WHERE transaction_id BETWEEN 300 AND 304;

UPDATE transactions
SET
    transaction_type = 'Withdrawal',
    sender_account_id = 2,
    receiver_account_id = NULL,
    amount = 5000.00,
    transaction_date = NOW(),
    transaction_status = 'Failed',
    synthetic_fraud_label = 'Fraud',
    synthetic_fraud_scenario = 'Repeated Failures'
WHERE transaction_id BETWEEN 400 AND 402;

SELECT
    transaction_id,
    sender_account_id,
    amount,
    transaction_status,
    transaction_date,
    synthetic_fraud_label,
    synthetic_fraud_scenario
FROM transactions
WHERE synthetic_fraud_label = 'Fraud'
ORDER BY transaction_id;

UPDATE transactions
SET
    transaction_type = 'Transfer',
    sender_account_id = 3,
    receiver_account_id = 4,
    amount = 18000.00,
    transaction_date = NOW(),
    transaction_status = 'Successful',
    synthetic_fraud_label = 'Fraud',
    synthetic_fraud_scenario = 'Repeated Transfers'
WHERE transaction_id BETWEEN 500 AND 504;

SELECT
    synthetic_fraud_scenario,
    COUNT(*) AS transaction_count
FROM transactions
WHERE synthetic_fraud_label = 'Fraud'
GROUP BY synthetic_fraud_scenario;

INSERT INTO fraud_alerts
(transaction_id, rule_code, risk_level, alert_reason)

SELECT
    transaction_id,
    'HIGH_AMOUNT',
    'High',
    'Transaction amount exceeds Rs. 100000'
FROM transactions
WHERE amount > 100000;

INSERT INTO fraud_alerts
(transaction_id, rule_code, risk_level, alert_reason)

SELECT
    t.transaction_id,
    'RAPID_ACTIVITY',
    'High',
    'Five or more transactions detected from the same account within one minute'
FROM transactions t
JOIN (
    SELECT
        sender_account_id,
        DATE_FORMAT(transaction_date, '%Y-%m-%d %H:%i') AS txn_minute
    FROM transactions
    WHERE sender_account_id IS NOT NULL
    GROUP BY
        sender_account_id,
        DATE_FORMAT(transaction_date, '%Y-%m-%d %H:%i')
    HAVING COUNT(*) >= 5
) suspicious
ON t.sender_account_id = suspicious.sender_account_id
AND DATE_FORMAT(t.transaction_date, '%Y-%m-%d %H:%i') = suspicious.txn_minute;

INSERT INTO fraud_alerts
(transaction_id, rule_code, risk_level, alert_reason)

SELECT
    t.transaction_id,
    'REPEATED_FAILURES',
    'Medium',
    'Three or more failed transactions detected from the same account within one minute'
FROM transactions t
JOIN (
    SELECT
        sender_account_id,
        DATE_FORMAT(transaction_date, '%Y-%m-%d %H:%i') AS txn_minute
    FROM transactions
    WHERE transaction_status = 'Failed'
    GROUP BY
        sender_account_id,
        DATE_FORMAT(transaction_date, '%Y-%m-%d %H:%i')
    HAVING COUNT(*) >= 3
) suspicious
ON t.sender_account_id = suspicious.sender_account_id
AND DATE_FORMAT(t.transaction_date, '%Y-%m-%d %H:%i') = suspicious.txn_minute
WHERE t.transaction_status = 'Failed';

INSERT INTO fraud_alerts
(transaction_id, rule_code, risk_level, alert_reason)

SELECT
    t.transaction_id,
    'REPEATED_TRANSFERS',
    'Medium',
    'Five or more transfers detected between the same accounts within one minute'
FROM transactions t
JOIN (
    SELECT
        sender_account_id,
        receiver_account_id,
        DATE_FORMAT(transaction_date, '%Y-%m-%d %H:%i') AS txn_minute
    FROM transactions
    WHERE transaction_type = 'Transfer'
    GROUP BY
        sender_account_id,
        receiver_account_id,
        DATE_FORMAT(transaction_date, '%Y-%m-%d %H:%i')
    HAVING COUNT(*) >= 5
) suspicious
ON t.sender_account_id = suspicious.sender_account_id
AND t.receiver_account_id = suspicious.receiver_account_id
AND DATE_FORMAT(t.transaction_date, '%Y-%m-%d %H:%i') = suspicious.txn_minute
WHERE t.transaction_type = 'Transfer';

SELECT
    alert_id,
    transaction_id,
    rule_code,
    risk_level,
    alert_reason,
    alert_status
FROM fraud_alerts
ORDER BY alert_id;

SELECT
    rule_code,
    risk_level,
    COUNT(*) AS total_alerts
FROM fraud_alerts
GROUP BY rule_code, risk_level;



WITH flagged_transactions AS (
    SELECT DISTINCT transaction_id
    FROM fraud_alerts
),
evaluation AS (
    SELECT
        t.transaction_id,
        t.synthetic_fraud_label,
        CASE
            WHEN f.transaction_id IS NOT NULL THEN 1
            ELSE 0
        END AS detected
    FROM transactions t
    LEFT JOIN flagged_transactions f
        ON t.transaction_id = f.transaction_id
)
SELECT
    SUM(
        CASE WHEN synthetic_fraud_label = 'Fraud'
        AND detected = 1 THEN 1 ELSE 0 END
    ) AS true_positives,

    SUM(
        CASE WHEN synthetic_fraud_label = 'Legitimate'
        AND detected = 1 THEN 1 ELSE 0 END
    ) AS false_positives,

    SUM(
        CASE WHEN synthetic_fraud_label = 'Fraud'
        AND detected = 0 THEN 1 ELSE 0 END
    ) AS false_negatives,

    SUM(
        CASE WHEN synthetic_fraud_label = 'Legitimate'
        AND detected = 0 THEN 1 ELSE 0 END
    ) AS true_negatives
FROM evaluation;


WITH flagged AS (
    SELECT DISTINCT transaction_id
    FROM fraud_alerts
),
evaluation AS (
    SELECT
        t.synthetic_fraud_label,
        CASE WHEN f.transaction_id IS NOT NULL
             THEN 1 ELSE 0 END AS detected
    FROM transactions t
    LEFT JOIN flagged f
        ON t.transaction_id = f.transaction_id
)
SELECT
    ROUND(
        SUM(CASE WHEN synthetic_fraud_label = 'Fraud'
                  AND detected = 1 THEN 1 ELSE 0 END)
        /
        NULLIF(SUM(detected), 0) * 100, 2
    ) AS precision_percentage,

    ROUND(
        SUM(CASE WHEN synthetic_fraud_label = 'Fraud'
                  AND detected = 1 THEN 1 ELSE 0 END)
        /
        NULLIF(SUM(synthetic_fraud_label = 'Fraud'), 0) * 100, 2
    ) AS recall_percentage
FROM evaluation;

INSERT INTO investigations
(alert_id, reviewer_name, investigation_status)
SELECT
    alert_id,
    'PayGuard Analyst',
    'Pending'
FROM fraud_alerts;

SELECT
    i.investigation_id,
    i.alert_id,
    f.transaction_id,
    f.rule_code,
    f.risk_level,
    i.reviewer_name,
    i.investigation_status
FROM investigations i
JOIN fraud_alerts f
    ON i.alert_id = f.alert_id;

SELECT
    i.investigation_id,
    f.transaction_id,
    f.rule_code,
    f.risk_level,
    f.alert_reason,
    i.investigation_status
FROM investigations i
JOIN fraud_alerts f
    ON i.alert_id = f.alert_id
ORDER BY f.risk_level DESC;

UPDATE investigations i
JOIN fraud_alerts f
    ON i.alert_id = f.alert_id
JOIN transactions t
    ON f.transaction_id = t.transaction_id
SET
    i.reviewer_name = 'Senior Fraud Analyst',
    i.investigation_status = 'Completed',
    i.investigation_result =
        CASE
            WHEN t.synthetic_fraud_label = 'Fraud'
                THEN 'Confirmed Fraud'
            ELSE 'Legitimate'
        END,
    i.investigation_notes =
        CASE
            WHEN t.synthetic_fraud_label = 'Fraud'
                THEN 'Synthetic test scenario confirmed for demonstration.'
            ELSE 'Transaction reviewed and classified as legitimate.'
        END,
    i.investigated_at = NOW();

UPDATE fraud_alerts
SET alert_status = 'Resolved'
WHERE alert_id IN (
    SELECT alert_id
    FROM investigations
    WHERE investigation_status = 'Completed'
);

SELECT
    investigation_result,
    COUNT(*) AS total_investigations
FROM investigations
GROUP BY investigation_result;

SELECT
    f.alert_id,
    f.transaction_id,
    f.rule_code,
    f.risk_level,
    f.alert_status,
    i.reviewer_name,
    i.investigation_status,
    i.investigation_result,
    i.investigated_at
FROM fraud_alerts f
JOIN investigations i
    ON f.alert_id = i.alert_id
ORDER BY f.alert_id;

SELECT 'customers' AS table_name, COUNT(*) AS total FROM customers
UNION ALL
SELECT 'accounts', COUNT(*) FROM accounts
UNION ALL
SELECT 'merchants', COUNT(*) FROM merchants
UNION ALL
SELECT 'locations', COUNT(*) FROM locations
UNION ALL
SELECT 'transactions', COUNT(*) FROM transactions
UNION ALL
SELECT 'fraud_alerts', COUNT(*) FROM fraud_alerts
UNION ALL
SELECT 'investigations', COUNT(*) FROM investigations;

SELECT
    synthetic_fraud_scenario,
    COUNT(*) AS total_transactions
FROM transactions
WHERE synthetic_fraud_label = 'Fraud'
GROUP BY synthetic_fraud_scenario;

SELECT
    rule_code,
    risk_level,
    COUNT(*) AS total_alerts
FROM fraud_alerts
GROUP BY rule_code, risk_level;

SELECT
    investigation_status,
    investigation_result,
    COUNT(*) AS total
FROM investigations
GROUP BY investigation_status, investigation_result;

SELECT COUNT(DISTINCT transaction_id) AS unique_flagged_transactions
FROM fraud_alerts;

SELECT
    COUNT(DISTINCT f.transaction_id) AS legitimate_transactions_flagged
FROM fraud_alerts f
JOIN transactions t
    ON f.transaction_id = t.transaction_id
WHERE t.synthetic_fraud_label = 'Legitimate';

SELECT
    transaction_id,
    COUNT(*) AS number_of_alerts
FROM fraud_alerts
GROUP BY transaction_id
HAVING COUNT(*) > 1;

INSERT INTO fraud_alerts
(transaction_id, rule_code, risk_level, alert_reason)

SELECT
    t.transaction_id,
    'UNUSUAL_SPENDING',
    'High',
    'Transaction amount is more than five times the account average outgoing transaction amount'

FROM transactions t

WHERE t.sender_account_id IS NOT NULL

AND (
    SELECT COUNT(*)
    FROM transactions h
    WHERE h.sender_account_id = t.sender_account_id
      AND h.transaction_id <> t.transaction_id
) >= 5

AND t.amount > 5 * (
    SELECT AVG(h.amount)
    FROM transactions h
    WHERE h.sender_account_id = t.sender_account_id
      AND h.transaction_id <> t.transaction_id
)

AND NOT EXISTS (
    SELECT 1
    FROM fraud_alerts f
    WHERE f.transaction_id = t.transaction_id
      AND f.rule_code = 'UNUSUAL_SPENDING'
);

SELECT
    f.transaction_id,
    t.sender_account_id,
    t.amount,
    f.risk_level,
    f.alert_reason
FROM fraud_alerts f
JOIN transactions t
    ON f.transaction_id = t.transaction_id
WHERE f.rule_code = 'UNUSUAL_SPENDING';

SELECT COUNT(*) AS unusual_spending_alerts
FROM fraud_alerts
WHERE rule_code = 'UNUSUAL_SPENDING';

SELECT location_id, city
FROM locations
WHERE location_id IN (1, 2, 3, 4, 5, 6);

SELECT
    transaction_id,
    sender_account_id,
    transaction_type,
    amount,
    location_id,
    transaction_date
FROM transactions
WHERE transaction_id IN (600, 601);

SELECT location_id, city
FROM locations
WHERE location_id IN (1, 2);

UPDATE transactions
SET
    sender_account_id = 5,
    receiver_account_id = NULL,
    transaction_type = 'Withdrawal',
    amount = 3000,
    transaction_status = 'Successful',
    transaction_date = NOW(),
    location_id = 1,
    synthetic_fraud_label = 'Fraud',
    synthetic_fraud_scenario = 'Geographical Anomaly'
WHERE transaction_id = 600;

UPDATE transactions
SET
    sender_account_id = 5,
    receiver_account_id = NULL,
    transaction_type = 'Withdrawal',
    amount = 3500,
    transaction_status = 'Successful',
    transaction_date = DATE_ADD(NOW(), INTERVAL 3 MINUTE),
    location_id = 2,
    synthetic_fraud_label = 'Fraud',
    synthetic_fraud_scenario = 'Geographical Anomaly'
WHERE transaction_id = 601;

SELECT
    transaction_id,
    sender_account_id,
    amount,
    transaction_date,
    location_id,
    synthetic_fraud_label,
    synthetic_fraud_scenario
FROM transactions
WHERE transaction_id IN (600, 601);

WITH transaction_sequence AS (
    SELECT
        transaction_id,
        sender_account_id,
        location_id,
        transaction_date,

        LEAD(transaction_id) OVER (
            PARTITION BY sender_account_id
            ORDER BY transaction_date
        ) AS next_transaction_id,

        LEAD(location_id) OVER (
            PARTITION BY sender_account_id
            ORDER BY transaction_date
        ) AS next_location_id,

        LEAD(transaction_date) OVER (
            PARTITION BY sender_account_id
            ORDER BY transaction_date
        ) AS next_transaction_date

    FROM transactions
    WHERE sender_account_id IS NOT NULL
      AND transaction_status = 'Successful'
)
SELECT *
FROM transaction_sequence
WHERE location_id <> next_location_id
  AND TIMESTAMPDIFF(
      MINUTE,
      transaction_date,
      next_transaction_date
  ) BETWEEN 0 AND 10;

WITH transaction_sequence AS (
    SELECT
        transaction_id,
        sender_account_id,
        location_id,
        transaction_date,

        LEAD(transaction_id) OVER (
            PARTITION BY sender_account_id
            ORDER BY transaction_date
        ) AS next_transaction_id,

        LEAD(location_id) OVER (
            PARTITION BY sender_account_id
            ORDER BY transaction_date
        ) AS next_location_id,

        LEAD(transaction_date) OVER (
            PARTITION BY sender_account_id
            ORDER BY transaction_date
        ) AS next_transaction_date

    FROM transactions
    WHERE sender_account_id = 5
      AND transaction_status = 'Successful'
)
SELECT *
FROM transaction_sequence
WHERE location_id <> next_location_id
  AND TIMESTAMPDIFF(
      MINUTE, transaction_date, next_transaction_date
  ) BETWEEN 0 AND 10;

INSERT INTO fraud_alerts
(transaction_id, rule_code, risk_level, alert_reason)

WITH transaction_sequence AS (
    SELECT
        transaction_id,
        sender_account_id,
        location_id,
        transaction_date,

        LEAD(location_id) OVER (
            PARTITION BY sender_account_id
            ORDER BY transaction_date, transaction_id
        ) AS next_location_id,

        LEAD(transaction_date) OVER (
            PARTITION BY sender_account_id
            ORDER BY transaction_date, transaction_id
        ) AS next_transaction_date

    FROM transactions
    WHERE sender_account_id IS NOT NULL
      AND transaction_status = 'Successful'
)
SELECT
    ts.transaction_id,
    'GEO_ANOMALY',
    'High',
    'Account made successful transactions in different locations within 10 minutes'
FROM transaction_sequence ts
WHERE ts.location_id <> ts.next_location_id
  AND TIMESTAMPDIFF(
      MINUTE, ts.transaction_date, ts.next_transaction_date
  ) BETWEEN 0 AND 10
  AND NOT EXISTS (
      SELECT 1
      FROM fraud_alerts f
      WHERE f.transaction_id = ts.transaction_id
        AND f.rule_code = 'GEO_ANOMALY'
  );

SELECT COUNT(*) AS geographical_alerts
FROM fraud_alerts
WHERE rule_code = 'GEO_ANOMALY';

SELECT
    t.synthetic_fraud_label,
    COUNT(DISTINCT t.transaction_id) AS transaction_count
FROM fraud_alerts f
JOIN transactions t
    ON f.transaction_id = t.transaction_id
WHERE f.rule_code = 'GEO_ANOMALY'
GROUP BY t.synthetic_fraud_label;

WITH transaction_sequence AS (
    SELECT
        transaction_id,
        sender_account_id,
        location_id,
        transaction_date,

        LEAD(location_id) OVER (
            PARTITION BY sender_account_id
            ORDER BY transaction_date, transaction_id
        ) AS next_location_id,

        LEAD(transaction_date) OVER (
            PARTITION BY sender_account_id
            ORDER BY transaction_date, transaction_id
        ) AS next_transaction_date

    FROM transactions
    WHERE sender_account_id IS NOT NULL
      AND transaction_status = 'Successful'
)
SELECT
    t.synthetic_fraud_label,
    COUNT(DISTINCT ts.transaction_id) AS transaction_count
FROM transaction_sequence ts
JOIN transactions t
    ON t.transaction_id = ts.transaction_id
WHERE ts.location_id <> ts.next_location_id
  AND TIMESTAMPDIFF(
      SECOND,
      ts.transaction_date,
      ts.next_transaction_date
  ) BETWEEN 0 AND 120
GROUP BY t.synthetic_fraud_label;

SELECT
    location_id,
    city,
    state,
    country
FROM locations
ORDER BY location_id;

ALTER TABLE locations
ADD COLUMN latitude DECIMAL(9,6),
ADD COLUMN longitude DECIMAL(9,6);

UPDATE locations
SET
    latitude = CASE location_id
        WHEN 1 THEN 19.076000
        WHEN 2 THEN 28.613900
        WHEN 3 THEN 12.971600
        WHEN 4 THEN 17.385000
        WHEN 5 THEN 22.572600
        WHEN 6 THEN 13.082700
        WHEN 7 THEN 18.520400
        WHEN 8 THEN 26.912400
        WHEN 9 THEN 23.022500
        WHEN 10 THEN 26.846700
        WHEN 11 THEN 23.259900
        WHEN 12 THEN 25.594100
        WHEN 13 THEN 23.344100
        WHEN 14 THEN 22.804600
        WHEN 15 THEN 21.170200
        WHEN 16 THEN 22.719600
        WHEN 17 THEN 9.931200
        WHEN 18 THEN 30.733300
        WHEN 19 THEN 26.144500
        WHEN 20 THEN 21.145800
    END,
    longitude = CASE location_id
        WHEN 1 THEN 72.877700
        WHEN 2 THEN 77.209000
        WHEN 3 THEN 77.594600
        WHEN 4 THEN 78.486700
        WHEN 5 THEN 88.363900
        WHEN 6 THEN 80.270700
        WHEN 7 THEN 73.856700
        WHEN 8 THEN 75.787300
        WHEN 9 THEN 72.571400
        WHEN 10 THEN 80.946200
        WHEN 11 THEN 77.412600
        WHEN 12 THEN 85.137600
        WHEN 13 THEN 85.309600
        WHEN 14 THEN 86.202900
        WHEN 15 THEN 72.831100
        WHEN 16 THEN 75.857700
        WHEN 17 THEN 76.267300
        WHEN 18 THEN 76.779400
        WHEN 19 THEN 91.736200
        WHEN 20 THEN 79.088200
    END
WHERE location_id BETWEEN 1 AND 20;

SELECT
    location_id,
    city,
    latitude,
    longitude
FROM locations
ORDER BY location_id;


WITH transaction_sequence AS (
    SELECT
        transaction_id,
        sender_account_id,
        location_id,
        transaction_date,

        LEAD(transaction_id) OVER (
            PARTITION BY sender_account_id
            ORDER BY transaction_date, transaction_id
        ) AS next_transaction_id,

        LEAD(location_id) OVER (
            PARTITION BY sender_account_id
            ORDER BY transaction_date, transaction_id
        ) AS next_location_id,

        LEAD(transaction_date) OVER (
            PARTITION BY sender_account_id
            ORDER BY transaction_date, transaction_id
        ) AS next_transaction_date

    FROM transactions
    WHERE sender_account_id = 5
      AND transaction_status = 'Successful'
),

distance_calculation AS (
    SELECT
        ts.*,
        l1.city AS first_city,
        l2.city AS second_city,

        6371 * 2 * ASIN(SQRT(
            POWER(SIN(RADIANS(l2.latitude - l1.latitude) / 2), 2)
            +
            COS(RADIANS(l1.latitude))
            * COS(RADIANS(l2.latitude))
            * POWER(SIN(RADIANS(l2.longitude - l1.longitude) / 2), 2)
        )) AS distance_km,

        TIMESTAMPDIFF(
            SECOND,
            ts.transaction_date,
            ts.next_transaction_date
        ) AS time_gap_seconds

    FROM transaction_sequence ts
    JOIN locations l1
        ON ts.location_id = l1.location_id
    JOIN locations l2
        ON ts.next_location_id = l2.location_id
)

SELECT
    transaction_id,
    next_transaction_id,
    first_city,
    second_city,
    ROUND(distance_km, 2) AS distance_km,
    time_gap_seconds,
    ROUND(distance_km / (time_gap_seconds / 3600), 2)
        AS required_speed_kmh

FROM distance_calculation

WHERE distance_km > 500
  AND time_gap_seconds BETWEEN 60 AND 600;

WITH transaction_sequence AS (
    SELECT
        transaction_id,
        sender_account_id,
        location_id,
        transaction_date,

        LEAD(transaction_id) OVER (
            PARTITION BY sender_account_id
            ORDER BY transaction_date, transaction_id
        ) AS next_transaction_id,

        LEAD(location_id) OVER (
            PARTITION BY sender_account_id
            ORDER BY transaction_date, transaction_id
        ) AS next_location_id,

        LEAD(transaction_date) OVER (
            PARTITION BY sender_account_id
            ORDER BY transaction_date, transaction_id
        ) AS next_transaction_date

    FROM transactions
    WHERE sender_account_id IS NOT NULL
      AND location_id IS NOT NULL
      AND transaction_status = 'Successful'
),

distance_calculation AS (
    SELECT
        ts.transaction_id,
        ts.next_transaction_id,

        6371 * 2 * ASIN(SQRT(
            POWER(SIN(RADIANS(l2.latitude - l1.latitude) / 2), 2)
            +
            COS(RADIANS(l1.latitude))
            * COS(RADIANS(l2.latitude))
            * POWER(SIN(RADIANS(l2.longitude - l1.longitude) / 2), 2)
        )) AS distance_km,

        TIMESTAMPDIFF(
            SECOND,
            ts.transaction_date,
            ts.next_transaction_date
        ) AS time_gap_seconds

    FROM transaction_sequence ts
    JOIN locations l1
        ON ts.location_id = l1.location_id
    JOIN locations l2
        ON ts.next_location_id = l2.location_id
),

candidate_pairs AS (
    SELECT
        transaction_id,
        next_transaction_id
    FROM distance_calculation
    WHERE distance_km > 500
      AND time_gap_seconds BETWEEN 60 AND 600
),

flagged_transactions AS (
    SELECT transaction_id
    FROM candidate_pairs

    UNION

    SELECT next_transaction_id
    FROM candidate_pairs
)

SELECT
    t.synthetic_fraud_label,
    COUNT(DISTINCT t.transaction_id) AS flagged_transactions
FROM flagged_transactions ft
JOIN transactions t
    ON ft.transaction_id = t.transaction_id
GROUP BY t.synthetic_fraud_label;

USE payguard;
WITH transaction_sequence AS (
    SELECT
        transaction_id,
        sender_account_id,
        location_id,
        transaction_date,

        LEAD(transaction_id) OVER (
            PARTITION BY sender_account_id
            ORDER BY transaction_date, transaction_id
        ) AS next_transaction_id,

        LEAD(location_id) OVER (
            PARTITION BY sender_account_id
            ORDER BY transaction_date, transaction_id
        ) AS next_location_id,

        LEAD(transaction_date) OVER (
            PARTITION BY sender_account_id
            ORDER BY transaction_date, transaction_id
        ) AS next_transaction_date

    FROM transactions
    WHERE sender_account_id IS NOT NULL
      AND location_id IS NOT NULL
      AND transaction_status = 'Successful'
)
SELECT
    ts.transaction_id,
    t1.synthetic_fraud_label,
    l1.city AS first_city,
    ts.next_transaction_id,
    t2.synthetic_fraud_label AS next_label,
    l2.city AS second_city,

    ROUND(
        6371 * 2 * ASIN(SQRT(
            POWER(SIN(RADIANS(l2.latitude-l1.latitude)/2),2)
            + COS(RADIANS(l1.latitude))
            * COS(RADIANS(l2.latitude))
            * POWER(SIN(RADIANS(l2.longitude-l1.longitude)/2),2)
        )), 2
    ) AS distance_km,

    TIMESTAMPDIFF(
        SECOND,
        ts.transaction_date,
        ts.next_transaction_date
    ) AS time_gap_seconds

FROM transaction_sequence ts
JOIN transactions t1 ON ts.transaction_id = t1.transaction_id
JOIN transactions t2 ON ts.next_transaction_id = t2.transaction_id
JOIN locations l1 ON ts.location_id = l1.location_id
JOIN locations l2 ON ts.next_location_id = l2.location_id

WHERE 6371 * 2 * ASIN(SQRT(
    POWER(SIN(RADIANS(l2.latitude-l1.latitude)/2),2)
    + COS(RADIANS(l1.latitude))
    * COS(RADIANS(l2.latitude))
    * POWER(SIN(RADIANS(l2.longitude-l1.longitude)/2),2)
)) > 500

AND TIMESTAMPDIFF(
    SECOND,
    ts.transaction_date,
    ts.next_transaction_date
) BETWEEN 60 AND 600;

SELECT
    transaction_id,
    sender_account_id,
    transaction_type,
    transaction_date,
    location_id,
    synthetic_fraud_label,
    synthetic_fraud_scenario
FROM transactions
WHERE transaction_id IN (74, 300, 600, 601)
ORDER BY sender_account_id, transaction_date;

INSERT INTO fraud_alerts
(transaction_id, rule_code, risk_level, alert_reason)

WITH transaction_sequence AS (
    SELECT
        transaction_id,
        sender_account_id,
        location_id,
        transaction_date,

        LEAD(transaction_id) OVER (
            PARTITION BY sender_account_id
            ORDER BY transaction_date, transaction_id
        ) AS next_transaction_id,

        LEAD(location_id) OVER (
            PARTITION BY sender_account_id
            ORDER BY transaction_date, transaction_id
        ) AS next_location_id,

        LEAD(transaction_date) OVER (
            PARTITION BY sender_account_id
            ORDER BY transaction_date, transaction_id
        ) AS next_transaction_date

    FROM transactions
    WHERE sender_account_id IS NOT NULL
      AND location_id IS NOT NULL
      AND transaction_status = 'Successful'
),

distance_calculation AS (
    SELECT
        ts.*,

        6371 * 2 * ASIN(SQRT(
            POWER(SIN(RADIANS(l2.latitude-l1.latitude)/2),2)
            + COS(RADIANS(l1.latitude))
            * COS(RADIANS(l2.latitude))
            * POWER(SIN(RADIANS(l2.longitude-l1.longitude)/2),2)
        )) AS distance_km

    FROM transaction_sequence ts
    JOIN locations l1 ON ts.location_id = l1.location_id
    JOIN locations l2 ON ts.next_location_id = l2.location_id
)

SELECT
    next_transaction_id,
    'GEO_TRAVEL_SPEED',
    'High',
    'Transaction followed activity in a location more than 500 km away within 10 minutes'
FROM distance_calculation
WHERE distance_km > 500
  AND TIMESTAMPDIFF(
      SECOND, transaction_date, next_transaction_date
  ) BETWEEN 60 AND 600
  AND NOT EXISTS (
      SELECT 1
      FROM fraud_alerts f
      WHERE f.transaction_id = distance_calculation.next_transaction_id
        AND f.rule_code = 'GEO_TRAVEL_SPEED'
  );

SELECT
    transaction_id,
    rule_code,
    risk_level,
    alert_reason
FROM fraud_alerts
WHERE rule_code = 'GEO_TRAVEL_SPEED';

SELECT
    transaction_id,
    transaction_type,
    receiver_account_id,
    amount,
    transaction_date,
    transaction_status
FROM transactions
WHERE transaction_id BETWEEN 700 AND 703;

SELECT *
FROM accounts
WHERE account_id = 6;

SELECT
    account_id,
    customer_id,
    account_number,
    balance,
    account_status
FROM accounts
WHERE account_id = 6;

UPDATE transactions
SET
    sender_account_id = NULL,
    receiver_account_id = 6,
    transaction_type = 'Deposit',
    amount = 30000,
    transaction_status = 'Successful',
    transaction_date = CASE transaction_id
        WHEN 700 THEN DATE_SUB(NOW(), INTERVAL 15 MINUTE)
        WHEN 701 THEN DATE_SUB(NOW(), INTERVAL 10 MINUTE)
        WHEN 702 THEN DATE_SUB(NOW(), INTERVAL 5 MINUTE)
        WHEN 703 THEN NOW()
    END,
    synthetic_fraud_label = 'Fraud',
    synthetic_fraud_scenario = 'Transaction Structuring'
WHERE transaction_id BETWEEN 700 AND 703;

SELECT
    transaction_id,
    receiver_account_id,
    transaction_type,
    amount,
    transaction_date,
    transaction_status,
    synthetic_fraud_label,
    synthetic_fraud_scenario
FROM transactions
WHERE transaction_id BETWEEN 700 AND 703
ORDER BY transaction_date;

WITH qualifying_windows AS (
    SELECT
        a.transaction_id AS starting_transaction,
        a.receiver_account_id,
        a.transaction_date AS window_start

    FROM transactions a
    JOIN transactions b
        ON a.receiver_account_id = b.receiver_account_id
        AND b.transaction_date >= a.transaction_date
        AND b.transaction_date < DATE_ADD(
            a.transaction_date, INTERVAL 24 HOUR
        )

    WHERE a.receiver_account_id = 6
      AND a.transaction_type = 'Deposit'
      AND a.transaction_status = 'Successful'
      AND a.amount < 100000
      AND b.transaction_type = 'Deposit'
      AND b.transaction_status = 'Successful'
      AND b.amount < 100000

    GROUP BY
        a.transaction_id,
        a.receiver_account_id,
        a.transaction_date

    HAVING SUM(b.amount) > 100000
)

SELECT DISTINCT
    t.transaction_id,
    t.receiver_account_id,
    t.amount,
    t.transaction_date,
    t.synthetic_fraud_label

FROM qualifying_windows qw
JOIN transactions t
    ON t.receiver_account_id = qw.receiver_account_id
    AND t.transaction_date >= qw.window_start
    AND t.transaction_date < DATE_ADD(
        qw.window_start, INTERVAL 24 HOUR
    )

WHERE t.transaction_type = 'Deposit'
  AND t.transaction_status = 'Successful'
  AND t.amount < 100000

ORDER BY t.transaction_date;

WITH qualifying_windows AS (
    SELECT
        a.transaction_id AS starting_transaction,
        a.receiver_account_id,
        a.transaction_date AS window_start

    FROM transactions a
    JOIN transactions b
        ON a.receiver_account_id = b.receiver_account_id
        AND b.transaction_date >= a.transaction_date
        AND b.transaction_date < DATE_ADD(
            a.transaction_date, INTERVAL 24 HOUR
        )

    WHERE a.receiver_account_id IS NOT NULL
      AND a.transaction_type = 'Deposit'
      AND a.transaction_status = 'Successful'
      AND a.amount < 100000
      AND b.transaction_type = 'Deposit'
      AND b.transaction_status = 'Successful'
      AND b.amount < 100000

    GROUP BY
        a.transaction_id,
        a.receiver_account_id,
        a.transaction_date

    HAVING SUM(b.amount) > 100000
   AND COUNT(b.transaction_id) >= 4
),

flagged_transactions AS (
    SELECT DISTINCT
        t.transaction_id

    FROM qualifying_windows qw
    JOIN transactions t
        ON t.receiver_account_id = qw.receiver_account_id
        AND t.transaction_date >= qw.window_start
        AND t.transaction_date < DATE_ADD(
            qw.window_start, INTERVAL 24 HOUR
        )

    WHERE t.transaction_type = 'Deposit'
      AND t.transaction_status = 'Successful'
      AND t.amount < 100000
)

SELECT
    t.synthetic_fraud_label,
    COUNT(*) AS flagged_transactions

FROM flagged_transactions ft
JOIN transactions t
    ON ft.transaction_id = t.transaction_id

GROUP BY t.synthetic_fraud_label;

WITH qualifying_windows AS (
    SELECT
        a.transaction_id AS starting_transaction,
        a.receiver_account_id,
        a.transaction_date AS window_start,
        SUM(b.amount) AS window_total

    FROM transactions a
    JOIN transactions b
        ON a.receiver_account_id = b.receiver_account_id
        AND b.transaction_date >= a.transaction_date
        AND b.transaction_date < DATE_ADD(
            a.transaction_date, INTERVAL 24 HOUR
        )

    WHERE a.receiver_account_id IS NOT NULL
      AND a.transaction_type = 'Deposit'
      AND a.transaction_status = 'Successful'
      AND a.amount < 100000
      AND b.transaction_type = 'Deposit'
      AND b.transaction_status = 'Successful'
      AND b.amount < 100000

    GROUP BY
        a.transaction_id,
        a.receiver_account_id,
        a.transaction_date

    HAVING SUM(b.amount) > 100000
)

SELECT DISTINCT
    t.transaction_id,
    t.receiver_account_id,
    t.amount,
    t.transaction_date,
    t.synthetic_fraud_label,
    t.synthetic_fraud_scenario,
    qw.window_total

FROM qualifying_windows qw
JOIN transactions t
    ON t.receiver_account_id = qw.receiver_account_id
    AND t.transaction_date >= qw.window_start
    AND t.transaction_date < DATE_ADD(
        qw.window_start, INTERVAL 24 HOUR
    )

WHERE t.transaction_type = 'Deposit'
  AND t.transaction_status = 'Successful'
  AND t.amount < 100000
  AND t.synthetic_fraud_label = 'Legitimate'

ORDER BY t.receiver_account_id, t.transaction_date;


SELECT
    fa.rule_code,
    COUNT(fa.alert_id) AS total_alerts,

    COUNT(DISTINCT t.transaction_id) AS unique_transactions_flagged,

    COUNT(DISTINCT CASE
        WHEN t.synthetic_fraud_label = 'Fraud'
        THEN t.transaction_id
    END) AS planted_fraud_detected,

    COUNT(DISTINCT CASE
        WHEN t.synthetic_fraud_label = 'Legitimate'
        THEN t.transaction_id
    END) AS legitimate_transactions_flagged

FROM fraud_alerts fa
JOIN transactions t
    ON fa.transaction_id = t.transaction_id

WHERE fa.rule_code IN (
    'HIGH_AMOUNT',
    'RAPID_ACTIVITY',
    'REPEATED_FAILURES',
    'REPEATED_TRANSFERS',
    'UNUSUAL_SPENDING',
    'GEO_TRAVEL_SPEED'
)

GROUP BY fa.rule_code
ORDER BY fa.rule_code;

WITH flagged_transactions AS (
    SELECT DISTINCT transaction_id
    FROM fraud_alerts
    WHERE rule_code IN (
        'HIGH_AMOUNT',
        'RAPID_ACTIVITY',
        'REPEATED_FAILURES',
        'REPEATED_TRANSFERS',
        'UNUSUAL_SPENDING',
        'GEO_TRAVEL_SPEED'
    )
),

evaluation AS (
    SELECT
        t.transaction_id,
        t.synthetic_fraud_label,
        CASE
            WHEN ft.transaction_id IS NOT NULL THEN 1
            ELSE 0
        END AS is_flagged
    FROM transactions t
    LEFT JOIN flagged_transactions ft
        ON t.transaction_id = ft.transaction_id
)

SELECT
    COUNT(*) AS total_transactions,

    SUM(CASE
        WHEN synthetic_fraud_label = 'Fraud'
        AND is_flagged = 1 THEN 1 ELSE 0
    END) AS true_positives,

    SUM(CASE
        WHEN synthetic_fraud_label = 'Legitimate'
        AND is_flagged = 1 THEN 1 ELSE 0
    END) AS false_positives,

    SUM(CASE
        WHEN synthetic_fraud_label = 'Fraud'
        AND is_flagged = 0 THEN 1 ELSE 0
    END) AS false_negatives,

    SUM(CASE
        WHEN synthetic_fraud_label = 'Legitimate'
        AND is_flagged = 0 THEN 1 ELSE 0
    END) AS true_negatives,

    ROUND(
        100.0 * SUM(CASE
            WHEN synthetic_fraud_label = 'Fraud'
            AND is_flagged = 1 THEN 1 ELSE 0
        END) /
        NULLIF(SUM(is_flagged), 0), 2
    ) AS precision_percentage,

    ROUND(
        100.0 * SUM(CASE
            WHEN synthetic_fraud_label = 'Fraud'
            AND is_flagged = 1 THEN 1 ELSE 0
        END) /
        NULLIF(SUM(CASE
            WHEN synthetic_fraud_label = 'Fraud' THEN 1 ELSE 0
        END), 0), 2
    ) AS recall_percentage

FROM evaluation;

/*businnes analysis*/
SELECT COUNT(transaction_id) AS transaction_count FROM transactions;
SELECT SUM(amount) AS transaction_amount FROM transactions;
SELECT AVG(amount) AS transaction_avg FROM transactions;
SELECT MAX(amount) AS transaction_max FROM transactions;
SELECT MIN(amount) AS transaction_min FROM transactions;

SELECT transaction_status, COUNT(transaction_id) AS transaction_count,SUM(amount) AS transaction_amount  FROM transactions GROUP BY transaction_status;
SELECT transaction_type, COUNT(transaction_id) AS transaction_count,SUM(amount) AS transaction_amount, AVG(amount) AS transaction_avg FROM transactions GROUP BY transaction_type;
SELECT c.customer_id, c.customer_name, COUNT(a.account_id) AS account_count, SUM(a.balance) AS total_balance FROM customers c INNER JOIN accounts a ON c.customer_id=a.customer_id GROUP BY c.customer_id, c.customer_name ORDER BY  account_count DESC;
SELECT l.city, l.state, COUNT(t.transaction_id) AS transaction_count, SUM(t.amount) AS transaction_amount FROM locations l INNER JOIN transactions t ON l.location_id=t.location_id  GROUP BY l.city, l.state ORDER BY transaction_count DESC;

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT t.transaction_id) AS transaction_count,
    SUM(t.amount) AS total_transaction_amount
FROM customers c
JOIN accounts a
    ON c.customer_id = a.customer_id
JOIN transactions t
    ON a.account_id = t.sender_account_id
    OR a.account_id = t.receiver_account_id
GROUP BY c.customer_id, c.customer_name
ORDER BY transaction_count DESC;
SELECT
    transaction_id,
    transaction_type,
    amount,
    transaction_date,
    transaction_status
FROM transactions
WHERE amount > 50000
ORDER BY amount DESC;
SELECT
    DATE(transaction_date) AS transaction_day,
    COUNT(transaction_id) AS transaction_count,
    SUM(amount) AS total_transaction_amount
FROM transactions
GROUP BY DATE(transaction_date)
ORDER BY transaction_day ASC;
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(a.account_id) AS account_count,
    AVG(a.balance) AS average_balance,
    SUM(a.balance) AS total_balance
FROM customers c
JOIN accounts a
    ON c.customer_id = a.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_balance DESC;
SELECT
    m.merchant_id,
    m.merchant_name,
    COUNT(t.transaction_id) AS transaction_count,
    SUM(t.amount) AS total_transaction_amount,
    AVG(t.amount) AS average_transaction_amount
FROM merchants m
JOIN transactions t
    ON m.merchant_id = t.merchant_id
GROUP BY m.merchant_id, m.merchant_name
ORDER BY total_transaction_amount DESC;

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT t.transaction_id) AS transaction_count
FROM customers c
JOIN accounts a
    ON c.customer_id = a.customer_id
JOIN transactions t
    ON a.account_id = t.sender_account_id
    OR a.account_id = t.receiver_account_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(DISTINCT t.transaction_id) > 50
ORDER BY transaction_count DESC;

SELECT
    YEAR(transaction_date) AS transaction_year,
    MONTH(transaction_date) AS transaction_month,
    COUNT(*) AS transaction_count,
    SUM(amount) AS total_transaction_amount,
    AVG(amount) AS average_transaction_amount
FROM transactions
GROUP BY
    YEAR(transaction_date),
    MONTH(transaction_date)
ORDER BY transaction_year, transaction_month;

SELECT
    a.account_id,
    a.account_number,
    COUNT(t.transaction_id) AS outgoing_transaction_count,
    SUM(t.amount) AS total_outgoing_amount
FROM accounts a
JOIN transactions t
    ON a.account_id = t.sender_account_id
WHERE t.transaction_status = 'Successful'
GROUP BY a.account_id, a.account_number
ORDER BY total_outgoing_amount DESC
LIMIT 10;

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT fa.alert_id) AS total_alerts,
    COUNT(DISTINCT CASE
        WHEN fa.risk_level = 'High' THEN fa.alert_id
    END) AS high_risk_alerts
FROM customers c
JOIN accounts a
    ON c.customer_id = a.customer_id
JOIN transactions t
    ON a.account_id = t.sender_account_id
    OR a.account_id = t.receiver_account_id
JOIN fraud_alerts fa
    ON t.transaction_id = fa.transaction_id
WHERE fa.rule_code IN (
    'HIGH_AMOUNT',
    'RAPID_ACTIVITY',
    'REPEATED_FAILURES',
    'REPEATED_TRANSFERS',
    'UNUSUAL_SPENDING',
    'GEO_TRAVEL_SPEED'
)
GROUP BY c.customer_id, c.customer_name
ORDER BY total_alerts DESC;

SELECT
    investigation_result,
    COUNT(*) AS investigation_count
FROM investigations
GROUP BY investigation_result
ORDER BY investigation_count DESC;

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT fa.alert_id) AS total_alerts,
    COUNT(DISTINCT CASE
        WHEN fa.risk_level = 'High' THEN fa.alert_id
    END) AS high_risk_alerts
FROM customers c
JOIN accounts a
    ON c.customer_id = a.customer_id
JOIN transactions t
    ON a.account_id = t.sender_account_id
    OR a.account_id = t.receiver_account_id
JOIN fraud_alerts fa
    ON t.transaction_id = fa.transaction_id
WHERE fa.rule_code IN (
    'HIGH_AMOUNT',
    'RAPID_ACTIVITY',
    'REPEATED_FAILURES',
    'REPEATED_TRANSFERS',
    'UNUSUAL_SPENDING',
    'GEO_TRAVEL_SPEED'
)
GROUP BY c.customer_id, c.customer_name
ORDER BY total_alerts DESC;

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT t.transaction_id) AS alerted_transaction_count,
    SUM(t.amount) AS total_transaction_exposure
FROM customers c
JOIN accounts a
    ON c.customer_id = a.customer_id
JOIN transactions t
    ON a.account_id = t.sender_account_id
    OR a.account_id = t.receiver_account_id
JOIN fraud_alerts fa
    ON t.transaction_id = fa.transaction_id
WHERE fa.rule_code IN (
    'HIGH_AMOUNT',
    'RAPID_ACTIVITY',
    'REPEATED_FAILURES',
    'REPEATED_TRANSFERS',
    'UNUSUAL_SPENDING',
    'GEO_TRAVEL_SPEED'
)
GROUP BY c.customer_id, c.customer_name
ORDER BY total_transaction_exposure DESC;

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT CASE
        WHEN i.investigation_status = 'Completed'
        THEN i.investigation_id
    END) AS completed_investigations,
    COUNT(DISTINCT CASE
        WHEN i.investigation_status = 'Pending'
        THEN i.investigation_id
    END) AS pending_investigations,
    COUNT(DISTINCT CASE
        WHEN i.investigation_status = 'In Progress'
        THEN i.investigation_id
    END) AS ongoing_investigations
FROM customers c
JOIN accounts a
    ON c.customer_id = a.customer_id
JOIN transactions t
    ON a.account_id = t.sender_account_id
    OR a.account_id = t.receiver_account_id
JOIN fraud_alerts fa
    ON t.transaction_id = fa.transaction_id
JOIN investigations i
    ON fa.alert_id = i.alert_id
WHERE fa.rule_code IN (
    'HIGH_AMOUNT',
    'RAPID_ACTIVITY',
    'REPEATED_FAILURES',
    'REPEATED_TRANSFERS',
    'UNUSUAL_SPENDING',
    'GEO_TRAVEL_SPEED'
)
GROUP BY c.customer_id, c.customer_name
ORDER BY completed_investigations DESC;

WITH detection AS (
    SELECT DISTINCT transaction_id
    FROM fraud_alerts
    WHERE rule_code IN (
        'HIGH_AMOUNT',
        'RAPID_ACTIVITY',
        'REPEATED_FAILURES',
        'REPEATED_TRANSFERS',
        'UNUSUAL_SPENDING',
        'GEO_TRAVEL_SPEED'
    )
)

SELECT
    t.synthetic_fraud_scenario AS fraud_scenario,

    COUNT(*) AS planted_fraud_transactions,

    COUNT(d.transaction_id) AS detected_transactions,

    COUNT(*) - COUNT(d.transaction_id) AS missed_transactions,

    ROUND(
        COUNT(d.transaction_id) * 100.0 / COUNT(*),
        2
    ) AS detection_percentage

FROM transactions t
LEFT JOIN detection d
    ON t.transaction_id = d.transaction_id

WHERE t.synthetic_fraud_label = 'Fraud'

GROUP BY t.synthetic_fraud_scenario
ORDER BY detection_percentage DESC;

SELECT
    rule_code,
    risk_level,
    COUNT(DISTINCT transaction_id) AS transactions_flagged,
    COUNT(alert_id) AS total_alerts
FROM fraud_alerts
WHERE rule_code IN (
    'HIGH_AMOUNT',
    'RAPID_ACTIVITY',
    'REPEATED_FAILURES',
    'REPEATED_TRANSFERS',
    'UNUSUAL_SPENDING',
    'GEO_TRAVEL_SPEED'
)
GROUP BY rule_code, risk_level
ORDER BY transactions_flagged DESC;

WITH transaction_sequence AS (
    SELECT
        transaction_id,
        sender_account_id,
        amount,
        transaction_date,

        LAG(amount) OVER (
            PARTITION BY sender_account_id
            ORDER BY transaction_date, transaction_id
        ) AS previous_amount,

        LAG(transaction_date) OVER (
            PARTITION BY sender_account_id
            ORDER BY transaction_date, transaction_id
        ) AS previous_transaction_date

    FROM transactions
    WHERE sender_account_id IS NOT NULL
      AND transaction_status = 'Successful'
)

SELECT
    transaction_id,
    sender_account_id,
    amount,
    previous_amount,
    transaction_date,
    previous_transaction_date,
    TIMESTAMPDIFF(
        SECOND,
        previous_transaction_date,
        transaction_date
    ) AS seconds_since_previous

FROM transaction_sequence
ORDER BY sender_account_id, transaction_date;

SELECT
    transaction_id,
    sender_account_id,
    amount,
    transaction_date,

    ROUND(
        AVG(amount) OVER (
            PARTITION BY sender_account_id
            ORDER BY transaction_date, transaction_id
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        ), 2
    ) AS moving_average_amount

FROM transactions
WHERE sender_account_id IS NOT NULL
  AND transaction_status = 'Successful'
ORDER BY sender_account_id, transaction_date;

WITH account_totals AS (
    SELECT
        a.account_id,
        a.account_number,
        a.customer_id,
        SUM(t.amount) AS total_outgoing_amount,
        COUNT(t.transaction_id) AS transaction_count

    FROM accounts a
    JOIN transactions t
        ON a.account_id = t.sender_account_id

    WHERE t.transaction_status = 'Successful'

    GROUP BY
        a.account_id,
        a.account_number,
        a.customer_id
)

SELECT
    account_id,
    account_number,
    customer_id,
    total_outgoing_amount,
    transaction_count,

    DENSE_RANK() OVER (
        ORDER BY total_outgoing_amount DESC
    ) AS account_rank

FROM account_totals
ORDER BY account_rank;













