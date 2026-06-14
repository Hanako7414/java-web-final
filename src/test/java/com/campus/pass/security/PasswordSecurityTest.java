package com.campus.pass.security;

import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

class PasswordSecurityTest {

    @Test
    void validatesLevelThreeComplexityRule() {
        assertTrue(PasswordSecurity.isComplex("Campus@2026"));
        assertFalse(PasswordSecurity.isComplex("campus@2026"));
        assertFalse(PasswordSecurity.isComplex("CAMPUS@2026"));
        assertFalse(PasswordSecurity.isComplex("CampusWeb"));
        assertFalse(PasswordSecurity.isComplex("Camp1!"));
    }

    @Test
    void hashesWithRandomSaltAndVerifies() {
        String first = PasswordSecurity.hash("Campus@2026");
        String second = PasswordSecurity.hash("Campus@2026");

        assertNotEquals(first, second);
        assertTrue(PasswordSecurity.verify("Campus@2026", first));
        assertFalse(PasswordSecurity.verify("Wrong@2026", first));
        assertFalse(PasswordSecurity.verify("Campus@2026", "broken"));
    }

    @Test
    void rejectsWeakPassword() {
        assertThrows(
                IllegalArgumentException.class,
                () -> PasswordSecurity.hash("12345678")
        );
    }
}
