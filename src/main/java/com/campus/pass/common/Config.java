package com.campus.pass.common;

import java.io.InputStream;
import java.util.Map;
import java.util.Properties;

public final class Config {

    private static final Properties PROPS = new Properties();
    private static final Map<String, String> ENV_KEYS = Map.of(
            "db.url", "CAMPUS_DB_URL",
            "db.username", "CAMPUS_DB_USERNAME",
            "db.password", "CAMPUS_DB_PASSWORD",
            "crypto.sm4KeyHex", "CAMPUS_SM4_KEY_HEX",
            "crypto.hmacKeyHex", "CAMPUS_HMAC_KEY_HEX"
    );

    static {
        try (InputStream in = Config.class.getClassLoader()
                .getResourceAsStream("config.properties")) {

            if (in == null) {
                throw new RuntimeException("找不到 config.properties，请检查 src/main/resources 目录");
            }

            PROPS.load(in);
        } catch (Exception e) {
            throw new RuntimeException("读取 config.properties 失败", e);
        }
    }

    private Config() {
    }

    public static String get(String key) {
        String systemValue = trimToNull(System.getProperty(key));
        if (systemValue != null) {
            return systemValue;
        }

        String envKey = ENV_KEYS.get(key);
        String envValue = envKey == null ? null : trimToNull(System.getenv(envKey));
        if (envValue != null) {
            return envValue;
        }

        return trimToNull(PROPS.getProperty(key));
    }

    public static String require(String key) {
        String value = get(key);
        if (value == null) {
            String envKey = ENV_KEYS.get(key);
            String hint = envKey == null ? key : envKey;
            throw new IllegalStateException("缺少配置 " + key + "，请设置环境变量 " + hint);
        }
        return value;
    }

    private static String trimToNull(String value) {
        if (value == null || value.isBlank()) {
            return null;
        }
        return value.trim();
    }
}
