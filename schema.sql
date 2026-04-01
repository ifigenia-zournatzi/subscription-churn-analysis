-- USERS TABLE
CREATE TABLE users (
    user_id INT PRIMARY KEY,
    age INT,
    gender VARCHAR(10)
);

-- SUBSCRIPTIONS TABLE
CREATE TABLE subscriptions (
    subscription_id INT PRIMARY KEY,
    user_id INT,
    subscription_type VARCHAR(50),
    monthly_charges DECIMAL(6,2),
    start_date DATE,
    end_date DATE,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- USAGE TABLE
CREATE TABLE usage (
    usage_id INT PRIMARY KEY,
    user_id INT,
    watch_time INT,
    device VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);
