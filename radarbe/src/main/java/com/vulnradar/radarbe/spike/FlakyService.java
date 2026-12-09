package com.vulnradar.radarbe.spike;

import io.github.resilience4j.circuitbreaker.annotation.CircuitBreaker;
import io.github.resilience4j.retry.annotation.Retry;
import org.springframework.stereotype.Service;

@Service
public class FlakyService {

    @Retry(name = "spike", fallbackMethod = "fallback")
    @CircuitBreaker(name = "spike")
    String call() {
        throw new IllegalStateException("VulnCheck does not respond");
    }

    private String fallback(Throwable ex) {
        return "fallback: " + ex.getClass().getSimpleName();
    }
}
