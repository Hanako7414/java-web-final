package com.campus.pass.security;

public final class MaskingUtil {

    private MaskingUtil() {
    }

    public static String name(String value) {
        if (value == null || value.isBlank()) {
            return "";
        }

        String name = value.trim();
        int[] codePoints = name.codePoints().toArray();
        if (codePoints.length == 1) {
            return "*";
        }
        if (codePoints.length == 2) {
            return new String(codePoints, 0, 1) + "*" + new String(codePoints, 1, 1);
        }
        return new String(codePoints, 0, 1)
                + "*".repeat(codePoints.length - 2)
                + new String(codePoints, codePoints.length - 1, 1);
    }

    public static String idCard(String value) {
        if (value == null || value.isBlank()) {
            return "";
        }

        String idCard = value.trim();
        if (idCard.length() < 10) {
            return maskMiddle(idCard, 2, 2);
        }
        return idCard.substring(0, 6)
                + "*".repeat(idCard.length() - 10)
                + idCard.substring(idCard.length() - 4);
    }

    public static String phone(String value) {
        if (value == null || value.isBlank()) {
            return "";
        }

        String phone = value.trim();
        if (phone.length() < 7) {
            return maskMiddle(phone, 1, 1);
        }
        return phone.substring(0, 3)
                + "*".repeat(phone.length() - 7)
                + phone.substring(phone.length() - 4);
    }

    private static String maskMiddle(String value, int prefix, int suffix) {
        if (value.length() <= prefix + suffix) {
            return "*".repeat(value.length());
        }
        return value.substring(0, prefix)
                + "*".repeat(value.length() - prefix - suffix)
                + value.substring(value.length() - suffix);
    }
}
