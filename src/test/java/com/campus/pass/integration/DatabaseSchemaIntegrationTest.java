package com.campus.pass.integration;

import com.campus.pass.common.Config;
import com.campus.pass.common.DbUtil;
import org.junit.jupiter.api.Test;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.Set;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.junit.jupiter.api.Assumptions.assumeTrue;

class DatabaseSchemaIntegrationTest {

    @Test
    void connectsToOpenGaussAndFindsRequiredSchema() throws Exception {
        assumeTrue(Config.get("db.password") != null, "未提供数据库密码，跳过集成测试");

        Set<String> requiredTables = Set.of(
                "sys_department",
                "sys_role",
                "sys_permission",
                "sys_role_permission",
                "sys_admin",
                "sys_admin_role",
                "appointment",
                "appointment_companion",
                "audit_log"
        );

        try (Connection connection = DbUtil.getConnection();
             PreparedStatement databaseStatement =
                     connection.prepareStatement("SELECT current_database()");
             ResultSet databaseResult = databaseStatement.executeQuery();
             PreparedStatement statement = connection.prepareStatement("""
                     SELECT table_name
                     FROM information_schema.tables
                     WHERE table_schema = 'public'
                     """);
             ResultSet resultSet = statement.executeQuery()) {
            assertTrue(databaseResult.next());
            assertEquals("campus_pass", databaseResult.getString(1));

            Set<String> actualTables = new java.util.HashSet<>();
            while (resultSet.next()) {
                actualTables.add(resultSet.getString(1));
            }
            assertTrue(actualTables.containsAll(requiredTables));
        }
    }

    @Test
    void seedsFourSeparatedAdministratorRoles() throws Exception {
        assumeTrue(Config.get("db.password") != null, "未提供数据库密码，跳过集成测试");

        try (Connection connection = DbUtil.getConnection();
             PreparedStatement statement = connection.prepareStatement(
                     "SELECT COUNT(*) FROM sys_role"
                             + " WHERE role_code IN (?, ?, ?, ?)"
             )) {
            statement.setString(1, "SYS_ADMIN");
            statement.setString(2, "SCHOOL_ADMIN");
            statement.setString(3, "DEPT_ADMIN");
            statement.setString(4, "AUDIT_ADMIN");
            try (ResultSet resultSet = statement.executeQuery()) {
                assertTrue(resultSet.next());
                assertEquals(4, resultSet.getInt(1));
            }
        }
    }
}
