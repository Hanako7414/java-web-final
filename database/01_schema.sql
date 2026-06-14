BEGIN;

CREATE TABLE IF NOT EXISTS sys_department (
    id BIGSERIAL PRIMARY KEY,
    dept_no VARCHAR(30) NOT NULL UNIQUE,
    dept_type VARCHAR(20) NOT NULL,
    dept_name VARCHAR(100) NOT NULL,
    deleted BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT ck_department_type
        CHECK (dept_type IN ('行政部门', '直属部门', '学院'))
);

CREATE TABLE IF NOT EXISTS sys_role (
    id BIGSERIAL PRIMARY KEY,
    role_code VARCHAR(30) NOT NULL UNIQUE,
    role_name VARCHAR(50) NOT NULL,
    description VARCHAR(300)
);

CREATE TABLE IF NOT EXISTS sys_permission (
    id BIGSERIAL PRIMARY KEY,
    permission_code VARCHAR(50) NOT NULL UNIQUE,
    permission_name VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS sys_role_permission (
    role_id BIGINT NOT NULL REFERENCES sys_role(id) ON DELETE CASCADE,
    permission_id BIGINT NOT NULL REFERENCES sys_permission(id) ON DELETE CASCADE,
    PRIMARY KEY (role_id, permission_id)
);

CREATE TABLE IF NOT EXISTS sys_admin (
    id BIGSERIAL PRIMARY KEY,
    real_name VARCHAR(50) NOT NULL,
    login_name VARCHAR(50) NOT NULL UNIQUE,
    password_hash VARCHAR(120) NOT NULL,
    department_id BIGINT REFERENCES sys_department(id),
    phone_enc TEXT,
    phone_hash CHAR(64),
    failed_login_count INTEGER NOT NULL DEFAULT 0,
    locked_until TIMESTAMPTZ,
    password_changed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_login_at TIMESTAMPTZ,
    enabled BOOLEAN NOT NULL DEFAULT TRUE,
    deleted BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT ck_admin_failed_login
        CHECK (failed_login_count >= 0)
);

CREATE TABLE IF NOT EXISTS sys_admin_role (
    admin_id BIGINT NOT NULL REFERENCES sys_admin(id) ON DELETE CASCADE,
    role_id BIGINT NOT NULL REFERENCES sys_role(id) ON DELETE CASCADE,
    PRIMARY KEY (admin_id, role_id)
);

CREATE TABLE IF NOT EXISTS appointment (
    id BIGSERIAL PRIMARY KEY,
    appointment_type VARCHAR(20) NOT NULL,
    apply_time TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    campus VARCHAR(50) NOT NULL,
    visit_start TIMESTAMPTZ NOT NULL,
    visit_end TIMESTAMPTZ NOT NULL,
    unit_name VARCHAR(100) NOT NULL,
    visitor_name VARCHAR(50) NOT NULL,
    id_card_enc TEXT NOT NULL,
    id_card_hash CHAR(64) NOT NULL,
    phone_enc TEXT NOT NULL,
    phone_hash CHAR(64) NOT NULL,
    transport VARCHAR(30) NOT NULL,
    car_plate VARCHAR(30),
    visit_department_id BIGINT REFERENCES sys_department(id),
    reception_teacher VARCHAR(50),
    visit_reason VARCHAR(500),
    audit_status VARCHAR(20) NOT NULL DEFAULT 'PENDING',
    audit_user_id BIGINT REFERENCES sys_admin(id),
    audit_time TIMESTAMPTZ,
    audit_opinion VARCHAR(500),
    qr_token_hash CHAR(64),
    deleted BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT ck_appointment_type
        CHECK (appointment_type IN ('PUBLIC', 'OFFICIAL')),
    CONSTRAINT ck_appointment_status
        CHECK (audit_status IN ('PENDING', 'APPROVED', 'REJECTED')),
    CONSTRAINT ck_appointment_time
        CHECK (visit_end > visit_start),
    CONSTRAINT ck_official_fields
        CHECK (
            appointment_type = 'PUBLIC'
            OR (
                visit_department_id IS NOT NULL
                AND reception_teacher IS NOT NULL
                AND visit_reason IS NOT NULL
            )
        )
);

CREATE TABLE IF NOT EXISTS appointment_companion (
    id BIGSERIAL PRIMARY KEY,
    appointment_id BIGINT NOT NULL
        REFERENCES appointment(id) ON DELETE CASCADE,
    companion_name VARCHAR(50) NOT NULL,
    id_card_enc TEXT NOT NULL,
    id_card_hash CHAR(64) NOT NULL,
    phone_enc TEXT NOT NULL,
    phone_hash CHAR(64) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS audit_log (
    id BIGSERIAL PRIMARY KEY,
    operator_user_id BIGINT,
    operator_login_name VARCHAR(50),
    role_code VARCHAR(30),
    operation VARCHAR(100) NOT NULL,
    target_type VARCHAR(50),
    target_id VARCHAR(100),
    result VARCHAR(20) NOT NULL,
    ip_address VARCHAR(45),
    details VARCHAR(1000),
    operation_time TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    integrity_hmac CHAR(64) NOT NULL,
    CONSTRAINT ck_audit_result
        CHECK (result IN ('SUCCESS', 'FAILURE'))
);

CREATE INDEX IF NOT EXISTS idx_admin_department
    ON sys_admin(department_id);
CREATE INDEX IF NOT EXISTS idx_admin_phone_hash
    ON sys_admin(phone_hash);
CREATE INDEX IF NOT EXISTS idx_appointment_apply_time
    ON appointment(apply_time);
CREATE INDEX IF NOT EXISTS idx_appointment_visit_time
    ON appointment(visit_start);
CREATE INDEX IF NOT EXISTS idx_appointment_campus
    ON appointment(campus);
CREATE INDEX IF NOT EXISTS idx_appointment_id_card_hash
    ON appointment(id_card_hash);
CREATE INDEX IF NOT EXISTS idx_appointment_phone_hash
    ON appointment(phone_hash);
CREATE INDEX IF NOT EXISTS idx_appointment_department_status
    ON appointment(visit_department_id, audit_status);
CREATE INDEX IF NOT EXISTS idx_companion_appointment
    ON appointment_companion(appointment_id);
CREATE INDEX IF NOT EXISTS idx_audit_operation_time
    ON audit_log(operation_time);
CREATE INDEX IF NOT EXISTS idx_audit_operator
    ON audit_log(operator_login_name, operation_time);

COMMENT ON COLUMN sys_admin.password_hash IS
    'SM3 salted hash generated by PasswordSecurity';
COMMENT ON COLUMN appointment.id_card_enc IS
    'SM4 encrypted identity card number';
COMMENT ON COLUMN appointment.id_card_hash IS
    'HMAC-SM3 blind index for exact lookup';
COMMENT ON COLUMN appointment.phone_enc IS
    'SM4 encrypted phone number';
COMMENT ON COLUMN appointment.phone_hash IS
    'HMAC-SM3 blind index for exact lookup';
COMMENT ON TABLE audit_log IS
    'Security audit records retained for at least six months';
COMMENT ON COLUMN audit_log.integrity_hmac IS
    'HMAC-SM3 integrity value generated by AuditIntegrity';

COMMIT;
