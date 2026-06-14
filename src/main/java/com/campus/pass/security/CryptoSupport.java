package com.campus.pass.security;

import org.bouncycastle.jce.provider.BouncyCastleProvider;

import java.security.Security;

final class CryptoSupport {

    static {
        if (Security.getProvider(BouncyCastleProvider.PROVIDER_NAME) == null) {
            Security.addProvider(new BouncyCastleProvider());
        }
    }

    private CryptoSupport() {
    }

    static void ensureProvider() {
        // Triggers static initialization.
    }
}
