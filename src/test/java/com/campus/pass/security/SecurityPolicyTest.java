package com.campus.pass.security;

import org.junit.jupiter.api.Test;

import java.time.Instant;

import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

class SecurityPolicyTest {

    @Test
    void locksAccountAtFifthFailureForThirtyMinutes() {
        Instant now = Instant.parse("2026-06-15T00:00:00Z");

        LoginSecurityPolicy.FailureResult fourth =
                LoginSecurityPolicy.registerFailure(3, now);
        LoginSecurityPolicy.FailureResult fifth =
                LoginSecurityPolicy.registerFailure(4, now);

        assertNull(fourth.lockedUntil());
        assertTrue(LoginSecurityPolicy.isLocked(fifth.lockedUntil(), now));
        assertFalse(LoginSecurityPolicy.isLocked(
                fifth.lockedUntil(),
                now.plusSeconds(30 * 60)
        ));
    }

    @Test
    void expiresPasswordsAfterNinetyDays() {
        Instant changedAt = Instant.parse("2026-01-01T00:00:00Z");

        assertFalse(LoginSecurityPolicy.isPasswordExpired(
                changedAt,
                changedAt.plusSeconds(89L * 24 * 60 * 60)
        ));
        assertTrue(LoginSecurityPolicy.isPasswordExpired(
                changedAt,
                changedAt.plusSeconds(90L * 24 * 60 * 60)
        ));
    }

    @Test
    void separatesAdministratorPermissions() {
        assertTrue(AccessControl.canManageAdmins(RoleCode.SYS_ADMIN));
        assertFalse(AccessControl.canManageAdmins(RoleCode.SCHOOL_ADMIN));
        assertTrue(AccessControl.canViewAuditLogs(RoleCode.AUDIT_ADMIN));
        assertFalse(AccessControl.canViewAuditLogs(RoleCode.SYS_ADMIN));
        assertTrue(AccessControl.canManageOfficialAppointment(
                RoleCode.DEPT_ADMIN,
                10L,
                10L
        ));
        assertFalse(AccessControl.canManageOfficialAppointment(
                RoleCode.DEPT_ADMIN,
                10L,
                11L
        ));
    }
}
