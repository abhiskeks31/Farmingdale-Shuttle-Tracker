package com.farmingdale.shuttle;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.scheduling.annotation.EnableScheduling;

@SpringBootApplication
@EnableScheduling
public class ShuttleBackendApplication {

	public static void main(String[] args) {

		// Set up the writable H2 database for the packaged demo.
		// Normal Spring Boot and Supabase runs are unaffected.
		DemoDatabaseBootstrap.prepare();

		SpringApplication.run(ShuttleBackendApplication.class, args);
	}
}

