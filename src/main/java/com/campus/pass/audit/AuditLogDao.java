package com.campus.pass.audit;

import com.campus.pass.common.DbUtil;
import com.campus.pass.security.SensitiveDataCrypto;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.Optional;

public final class AuditLogDao {

    private static final String INSERT_SQL = """
            INSERT INTO audit_log (
                operator_user_id, operator_login_name, role_code, operation,
                target_type, target_id, result, ip_address, details,
                operation_time, integrity_hmac
            ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
            RETURNING id
            """;

    private static final String SELECT_BY_ID_SQL = """
            SELECT id, operator_user_id, operator_login_name, role_code, operation,
                   target_type, target_id, result, ip_address, details,
                   operation_time, integrity_hmac
              FROM audit_log
             WHERE id = ?
            """;

    private final SensitiveDataCrypto crypto;

    public AuditLogDao(SensitiveDataCrypto crypto) {
        this.crypto = crypto;
    }

    public long save(AuditEvent event) throws SQLException {
        return DbUtil.inTransaction(connection -> save(connection, event));
    }

    public long save(Connection connection, AuditEvent event) throws SQLException {
        String hmac = AuditIntegrity.sign(event, crypto);
        try (PreparedStatement statement = connection.prepareStatement(INSERT_SQL)) {
            setNullableLong(statement, 1, event.operatorUserId());
            statement.setString(2, event.operatorLoginName());
            statement.setString(3, event.roleCode());
            statement.setString(4, event.operation());
            statement.setString(5, event.targetType());
            statement.setString(6, event.targetId());
            statement.setString(7, event.result());
            statement.setString(8, event.ipAddress());
            statement.setString(9, event.details());
            statement.setTimestamp(10, Timestamp.from(event.operationTime()));
            statement.setString(11, hmac);

            try (ResultSet resultSet = statement.executeQuery()) {
                if (!resultSet.next()) {
                    throw new SQLException("审计日志写入后未返回主键");
                }
                return resultSet.getLong(1);
            }
        }
    }

    public Optional<AuditLogRecord> findById(long id) throws SQLException {
        try (Connection connection = DbUtil.getConnection();
             PreparedStatement statement = connection.prepareStatement(SELECT_BY_ID_SQL)) {
            statement.setLong(1, id);
            try (ResultSet resultSet = statement.executeQuery()) {
                return resultSet.next()
                        ? Optional.of(map(resultSet))
                        : Optional.empty();
            }
        }
    }

    public boolean verify(AuditLogRecord record) {
        return AuditIntegrity.verify(record.event(), record.integrityHmac(), crypto);
    }

    private static AuditLogRecord map(ResultSet resultSet) throws SQLException {
        long operatorId = resultSet.getLong("operator_user_id");
        Long nullableOperatorId = resultSet.wasNull() ? null : operatorId;
        AuditEvent event = new AuditEvent(
                nullableOperatorId,
                resultSet.getString("operator_login_name"),
                resultSet.getString("role_code"),
                resultSet.getString("operation"),
                resultSet.getString("target_type"),
                resultSet.getString("target_id"),
                resultSet.getString("result"),
                resultSet.getString("ip_address"),
                resultSet.getString("details"),
                resultSet.getTimestamp("operation_time").toInstant()
        );
        return new AuditLogRecord(
                resultSet.getLong("id"),
                event,
                resultSet.getString("integrity_hmac")
        );
    }

    private static void setNullableLong(
            PreparedStatement statement,
            int index,
            Long value
    ) throws SQLException {
        if (value == null) {
            statement.setNull(index, java.sql.Types.BIGINT);
        } else {
            statement.setLong(index, value);
        }
    }
}
