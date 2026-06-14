package com.campus.pass.security;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.SecureRandom;
import java.util.regex.Pattern;

public final class PasswordSecurity {

    private static final String VERSION = "sm3v1";
    private static final int SALT_BYTES = 16;
    private static final SecureRandom RANDOM = new SecureRandom();
    private static final Pattern UPPER = Pattern.compile("[A-Z]");
    private static final Pattern LOWER = Pattern.compile("[a-z]");
    private static final Pattern DIGIT = Pattern.compile("\\d");
    private static final Pattern SPECIAL = Pattern.compile("[^A-Za-z0-9]");

    private PasswordSecurity() {
    }

    public static boolean isComplex(String password) {
        return password != null
                && password.length() >= 8
                && UPPER.matcher(password).find()
                && LOWER.matcher(password).find()
                && DIGIT.matcher(password).find()
                && SPECIAL.matcher(password).find();
    }

    public static String hash(String password) {
        if (!isComplex(password)) {
            throw new IllegalArgumentException("密码至少8位，且必须包含大小写字母、数字和特殊字符");
        }

        byte[] salt = new byte[SALT_BYTES];
        RANDOM.nextBytes(salt);
        byte[] digest = digest(salt, password);
        return VERSION + "$" + HexCodec.encode(salt) + "$" + HexCodec.encode(digest);
    }

    public static boolean verify(String password, String storedHash) {
        if (password == null || storedHash == null) {
            return false;
        }

        String[] parts = storedHash.split("\\$", -1);
        if (parts.length != 3 || !VERSION.equals(parts[0])) {
            return false;
        }

        try {
            byte[] salt = HexCodec.decode(parts[1]);
            byte[] expected = HexCodec.decode(parts[2]);
            byte[] actual = digest(salt, password);
            return MessageDigest.isEqual(expected, actual);
        } catch (IllegalArgumentException e) {
            return false;
        }
    }

    private static byte[] digest(byte[] salt, String password) {
        try {
            CryptoSupport.ensureProvider();
            MessageDigest digest = MessageDigest.getInstance("SM3", "BC");
            digest.update(salt);
            digest.update(password.getBytes(StandardCharsets.UTF_8));
            return digest.digest();
        } catch (Exception e) {
            throw new IllegalStateException("SM3密码摘要计算失败", e);
        }
    }
}
