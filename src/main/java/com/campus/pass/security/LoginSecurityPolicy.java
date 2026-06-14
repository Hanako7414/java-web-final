package com.campus.pass.security;

import java.time.Duration;
import java.time.Instant;

public final class LoginSecurityPolicy {

    public static final int MAX_FAILED_ATTEMPTS = 5;
    public static final Duration LOCK_DURATION = Duration.ofMinutes(30);
    public static final Duration SESSION_TIMEOUT = Duration.ofMinutes(30);
    public static final Duration PASSWORD_MAX_AGE = Duration.ofDays(90);

    private LoginSecurityPolicy() {
    }

    public static boolean isLocked(Instant lockedUntil, Instant now) {
        return lockedUntil != null && lockedUntil.isAfter(now);
    }

    public static boolean isPasswordExpired(Instant passwordChangedAt, Instant now) {
        return passwordChangedAt == null
                || !passwordChangedAt.plus(PASSWORD_MAX_AGE).isAfter(now);
    }

    public static FailureResult registerFailure(int currentFailures, Instant now) {
        int failures = currentFailures + 1;
        Instant lockedUntil = failures >= MAX_FAILED_ATTEMPTS
                ? now.plus(LOCK_DURATION)
                : null;
        return new FailureResult(failures, lockedUntil);
    }

    public record FailureResult(int failedAttempts, Instant lockedUntil) {
    }
}
