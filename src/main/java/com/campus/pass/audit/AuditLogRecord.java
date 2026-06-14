package com.campus.pass.audit;

public record AuditLogRecord(long id, AuditEvent event, String integrityHmac) {
}
