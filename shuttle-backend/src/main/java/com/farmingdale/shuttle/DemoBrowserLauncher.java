package com.farmingdale.shuttle;

import java.io.IOException;
import org.springframework.boot.context.event.ApplicationReadyEvent;
import org.springframework.context.annotation.Profile;
import org.springframework.context.event.EventListener;
import org.springframework.stereotype.Component;

@Component
@Profile("demo")
public class DemoBrowserLauncher {

    @EventListener(ApplicationReadyEvent.class)
    public void openBrowser() {

        // Only launch the browser on Windows.
        String os = System.getProperty("os.name", "");

        if (!os.toLowerCase().contains("windows")) {
            return;
        }

        String url = "http://localhost:8080";

        try {
            // Opens the URL using the Windows default browser.
            new ProcessBuilder(
                    "rundll32.exe",
                    "url.dll,FileProtocolHandler",
                    url
            ).start();

            System.out.println("Opening Shuttle Tracker: " + url);

        } catch (IOException e) {
            System.err.println(
                    "Could not open the browser automatically. "
                            + "Please visit " + url
            );
        }
    }
}
