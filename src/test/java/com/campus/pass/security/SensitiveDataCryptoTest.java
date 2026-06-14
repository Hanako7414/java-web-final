package com.campus.pass.security;

import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

class SensitiveDataCryptoTest {

    private static final String SM4_KEY = "00112233445566778899aabbccddeeff";
    private static final String HMAC_KEY =
            "00112233445566778899aabbccddeeff00112233445566778899aabbccddeeff";

    private final SensitiveDataCrypto crypto =
            new SensitiveDataCrypto(SM4_KEY, HMAC_KEY);

    @Test
    void encryptsAndDecryptsSensitiveData() {
        String first = crypto.encrypt("330106200001011234");
        String second = crypto.encrypt("330106200001011234");

        assertNotEquals(first, second);
        assertEquals("330106200001011234", crypto.decrypt(first));
        assertEquals("330106200001011234", crypto.decrypt(second));
    }

    @Test
    void createsStableBlindIndexForExactLookup() {
        String index = crypto.blindIndex(" 138 0013 8000 ");

        assertEquals(index, crypto.blindIndex("13800138000"));
        assertTrue(crypto.verifyBlindIndex("13800138000", index));
        assertFalse(crypto.verifyBlindIndex("13900139000", index));
    }

    @Test
    void signsAndVerifiesIntegrityData() {
        String hmac = crypto.hmacSm3Hex("LOGIN|admin|SUCCESS");

        assertEquals(64, hmac.length());
        assertTrue(crypto.verifyHmac("LOGIN|admin|SUCCESS", hmac));
        assertFalse(crypto.verifyHmac("LOGIN|admin|FAILURE", hmac));
    }
}
