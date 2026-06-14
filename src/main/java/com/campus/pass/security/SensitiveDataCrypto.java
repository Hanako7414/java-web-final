package com.campus.pass.security;

import com.campus.pass.common.Config;

import javax.crypto.Cipher;
import javax.crypto.Mac;
import javax.crypto.spec.IvParameterSpec;
import javax.crypto.spec.SecretKeySpec;
import java.nio.ByteBuffer;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.SecureRandom;
import java.util.Base64;
import java.util.Locale;

public final class SensitiveDataCrypto {

    private static final byte FORMAT_VERSION = 1;
    private static final int SM4_KEY_BYTES = 16;
    private static final int IV_BYTES = 16;
    private static final SecureRandom RANDOM = new SecureRandom();

    private final byte[] sm4Key;
    private final byte[] hmacKey;

    public SensitiveDataCrypto(String sm4KeyHex, String hmacKeyHex) {
        this.sm4Key = HexCodec.decode(sm4KeyHex);
        this.hmacKey = HexCodec.decode(hmacKeyHex);
        if (sm4Key.length != SM4_KEY_BYTES) {
            throw new IllegalArgumentException("SM4密钥必须为32个十六进制字符");
        }
        if (hmacKey.length < 16) {
            throw new IllegalArgumentException("HMAC密钥至少为32个十六进制字符");
        }
    }

    public static SensitiveDataCrypto fromConfig() {
        return new SensitiveDataCrypto(
                Config.require("crypto.sm4KeyHex"),
                Config.require("crypto.hmacKeyHex")
        );
    }

    public String encrypt(String plaintext) {
        if (plaintext == null) {
            return null;
        }

        try {
            CryptoSupport.ensureProvider();
            byte[] iv = new byte[IV_BYTES];
            RANDOM.nextBytes(iv);

            Cipher cipher = Cipher.getInstance("SM4/CBC/PKCS7Padding", "BC");
            cipher.init(
                    Cipher.ENCRYPT_MODE,
                    new SecretKeySpec(sm4Key, "SM4"),
                    new IvParameterSpec(iv)
            );
            byte[] ciphertext = cipher.doFinal(plaintext.getBytes(StandardCharsets.UTF_8));

            ByteBuffer payload = ByteBuffer.allocate(1 + iv.length + ciphertext.length);
            payload.put(FORMAT_VERSION);
            payload.put(iv);
            payload.put(ciphertext);
            return Base64.getUrlEncoder().withoutPadding().encodeToString(payload.array());
        } catch (Exception e) {
            throw new IllegalStateException("SM4加密失败", e);
        }
    }

    public String decrypt(String encodedCiphertext) {
        if (encodedCiphertext == null) {
            return null;
        }

        try {
            byte[] payload = Base64.getUrlDecoder().decode(encodedCiphertext);
            if (payload.length <= 1 + IV_BYTES || payload[0] != FORMAT_VERSION) {
                throw new IllegalArgumentException("密文格式不正确");
            }

            byte[] iv = new byte[IV_BYTES];
            byte[] ciphertext = new byte[payload.length - 1 - IV_BYTES];
            System.arraycopy(payload, 1, iv, 0, IV_BYTES);
            System.arraycopy(payload, 1 + IV_BYTES, ciphertext, 0, ciphertext.length);

            CryptoSupport.ensureProvider();
            Cipher cipher = Cipher.getInstance("SM4/CBC/PKCS7Padding", "BC");
            cipher.init(
                    Cipher.DECRYPT_MODE,
                    new SecretKeySpec(sm4Key, "SM4"),
                    new IvParameterSpec(iv)
            );
            return new String(cipher.doFinal(ciphertext), StandardCharsets.UTF_8);
        } catch (IllegalArgumentException e) {
            throw e;
        } catch (Exception e) {
            throw new IllegalStateException("SM4解密失败", e);
        }
    }

    public String blindIndex(String value) {
        if (value == null) {
            return null;
        }
        return hmacSm3Hex(normalize(value));
    }

    public boolean verifyBlindIndex(String value, String expectedHex) {
        if (value == null) {
            return expectedHex == null;
        }
        return verifyHmac(normalize(value), expectedHex);
    }

    public String hmacSm3Hex(String value) {
        try {
            CryptoSupport.ensureProvider();
            Mac mac = Mac.getInstance("HMACSM3", "BC");
            mac.init(new SecretKeySpec(hmacKey, "HMACSM3"));
            return HexCodec.encode(mac.doFinal(value.getBytes(StandardCharsets.UTF_8)));
        } catch (Exception e) {
            throw new IllegalStateException("HMAC-SM3计算失败", e);
        }
    }

    public boolean verifyHmac(String value, String expectedHex) {
        if (value == null || expectedHex == null) {
            return false;
        }
        try {
            return MessageDigest.isEqual(
                    HexCodec.decode(hmacSm3Hex(value)),
                    HexCodec.decode(expectedHex)
            );
        } catch (IllegalArgumentException e) {
            return false;
        }
    }

    private static String normalize(String value) {
        return value.trim().replace(" ", "").toUpperCase(Locale.ROOT);
    }
}
