package com.vulnradar.radarbe;

import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

import static org.junit.jupiter.api.Assertions.fail;

@SpringBootTest
class RadarbeApplicationTests {

    @Test
    void contextLoads() {
    }

    @Test
    void failTestIntentionally() {
        fail("Intentional error: check, whether CI makes red checks");
    }
}
