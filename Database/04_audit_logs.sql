-- ===========================================
-- Ahera Fleet Solutions
-- Module: Audit Logs
-- File: 04_audit_logs.sql
-- ===========================================

CREATE TABLE audit_logs (

    audit_log_id SERIAL PRIMARY KEY,

    user_id INTEGER,

    action TEXT NOT NULL,

    table_name TEXT NOT NULL,

    record_id INTEGER,

    description TEXT,

    ip_address TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE SET NULL

);