package com.vulnradar.radarbe.spike;

import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/spike")
@RequiredArgsConstructor
public class SpikeController {

    private final FlakyService flakyService;

    @GetMapping("/ping")
    String ping() {
        return "pong";
    }

    @GetMapping("/flaky")
    String flaky() {
        return flakyService.call();
    }
}
