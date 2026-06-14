package com.campus.pass.security;

import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;

class MaskingUtilTest {

    @Test
    void masksNamesForQrCode() {
        assertEquals("张*三", MaskingUtil.name("张三"));
        assertEquals("张*三", MaskingUtil.name("张小三"));
        assertEquals("欧**明", MaskingUtil.name("欧阳小明"));
    }

    @Test
    void masksIdentityCardAndPhone() {
        assertEquals(
                "330106********1234",
                MaskingUtil.idCard("330106200001011234")
        );
        assertEquals("138****8000", MaskingUtil.phone("13800138000"));
    }
}
