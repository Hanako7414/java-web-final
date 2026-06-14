package com.campus.pass.audit;

import com.campus.pass.security.SensitiveDataCrypto;

public final class AuditIntegrity {

    private AuditIntegrity() {
    }

    public static String sign(AuditEvent event, SensitiveDataCrypto crypto) {
        return crypto.hmacSm3Hex(canonical(event));
    }

    public static boolean verify(
            AuditEvent event,
            String expectedHmac,
            SensitiveDataCrypto crypto
    ) {
        return crypto.verifyHmac(canonical(event), expectedHmac);
    }

    static String canonical(AuditEvent event) {
        return field(event.operatorUserId())
                + field(event.operatorLoginName())
                + field(event.roleCode())
                + field(event.operation())
                + field(event.targetType())
                + field(event.targetId())
                + field(event.result())
                + field(event.ipAddress())
                + field(event.details())
                + field(event.operationTime().toString());
    }

    private static String field(Object value) {
        String text = value == null ? "" : String.valueOf(value);
        return text.length() + ":" + text;
    }
}
