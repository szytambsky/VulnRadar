package com.vulnradar.radarbe.spike;

import lombok.extern.slf4j.Slf4j;
import net.javacrumbs.shedlock.spring.annotation.SchedulerLock;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

@Slf4j
@Component
public class SpikeJob {

    @Scheduled(fixedRate = 5000)
    @SchedulerLock(name = "spikeJob", lockAtMostFor = "PT30S", lockAtLeastFor = "PT4S")
    void run() {
        log.info("spikeJob: has lock, execute job");
    }
}
