package com.campus.pass.audit;

import com.campus.pass.security.SensitiveDataCrypto;
import org.junit.jupiter.api.Test;

import java.time.Instant;

import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

class AuditIntegrityTest {

    private static final SensitiveDataCrypto CRYPTO = new SensitiveDataCrypto(
            "00112233445566778899aabbccddeeff",
            "00112233445566778899aabbccddeeff00112233445566778899aabbccddeeff"
    );

    @Test
    void detectsAuditLogTampering() {
        AuditEvent event = event("SUCCESS");
        String hmac = AuditIntegrity.sign(event, CRYPTO);

        assertTrue(AuditIntegrity.verify(event, hmac, CRYPTO));
        assertFalse(AuditIntegrity.verify(event("FAILURE"), hmac, CRYPTO));
    }

    private static AuditEvent event(String result) {
        return new AuditEvent(
                1L,
                "admin",
                "SCHOOL_ADMIN",
                "APPOINTMENT_VIEW",
                "appointment",
                "10",
                result,
                "127.0.0.1",
                "view appointment detail",
                Instant.parse("2026-06-15T01:02:03.123456Z")
        );
    }
}
