package com.campus.pass.integration;

import com.campus.pass.audit.AuditEvent;
import com.campus.pass.audit.AuditLogDao;
import com.campus.pass.audit.AuditLogRecord;
import com.campus.pass.common.Config;
import com.campus.pass.common.DbUtil;
import com.campus.pass.security.SensitiveDataCrypto;
import org.junit.jupiter.api.Test;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.time.Instant;

import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.junit.jupiter.api.Assumptions.assumeTrue;

class AuditLogDaoIntegrationTest {

    @Test
    void writesAndVerifiesAuditLogInsideRollbackTransaction() throws Exception {
        assumeTrue(Config.get("db.password") != null, "未提供数据库密码，跳过集成测试");
        assumeTrue(Config.get("crypto.sm4KeyHex") != null, "未提供SM4密钥，跳过集成测试");
        assumeTrue(Config.get("crypto.hmacKeyHex") != null, "未提供HMAC密钥，跳过集成测试");

        SensitiveDataCrypto crypto = SensitiveDataCrypto.fromConfig();
        AuditLogDao dao = new AuditLogDao(crypto);
        AuditEvent event = new AuditEvent(
                null,
                "integration-test",
                "AUDIT_ADMIN",
                "DATABASE_TEST",
                "audit_log",
                null,
                "SUCCESS",
                "127.0.0.1",
                "transaction will be rolled back",
                Instant.now()
        );

        try (Connection connection = DbUtil.getConnection()) {
            connection.setAutoCommit(false);
            try {
                long id = dao.save(connection, event);
                AuditLogRecord record = read(connection, id);
                assertTrue(dao.verify(record));
            } finally {
                connection.rollback();
            }
        }
    }

    private static AuditLogRecord read(Connection connection, long id) throws Exception {
        try (PreparedStatement statement = connection.prepareStatement("""
                SELECT operator_user_id, operator_login_name, role_code, operation,
                       target_type, target_id, result, ip_address, details,
                       operation_time, integrity_hmac
                  FROM audit_log
                 WHERE id = ?
                """)) {
            statement.setLong(1, id);
            try (ResultSet resultSet = statement.executeQuery()) {
                assertTrue(resultSet.next());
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
                        id,
                        event,
                        resultSet.getString("integrity_hmac")
                );
            }
        }
    }
}
