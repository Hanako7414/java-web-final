package com.campus.pass.audit;

import java.time.Instant;
import java.time.temporal.ChronoUnit;

public record AuditEvent(
        Long operatorUserId,
        String operatorLoginName,
        String roleCode,
        String operation,
        String targetType,
        String targetId,
        String result,
        String ipAddress,
        String details,
        Instant operationTime
) {
    public AuditEvent {
        if (operation == null || operation.isBlank()) {
            throw new IllegalArgumentException("审计操作类型不能为空");
        }
        if (result == null || result.isBlank()) {
            throw new IllegalArgumentException("审计结果不能为空");
        }
        if (operationTime == null) {
            operationTime = Instant.now();
        }
        operationTime = operationTime.truncatedTo(ChronoUnit.MICROS);
    }
}
