package com.farmingdale.shuttle;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;

/**
 * For the packaged Windows demo only: install the bundled H2 database into a
 * per-user writable folder on first launch, then reuse it on future launches.
 */
public final class DemoDatabaseBootstrap {

    private DemoDatabaseBootstrap() {
    }

    public static void prepare() {
        String seedLocation = System.getProperty("shuttle.demo.seed-db");
        String profile = System.getProperty("spring.profiles.active", "");

        // Normal Supabase runs, tests, and ordinary demo JAR runs are unchanged.
        if (!"demo".equalsIgnoreCase(profile) || seedLocation == null || seedLocation.isBlank()) {
            return;
        }

        String localAppData = System.getenv("LOCALAPPDATA");
        Path localDataRoot = localAppData == null || localAppData.isBlank()
                ? Paths.get(System.getProperty("user.home"), "AppData", "Local")
                : Paths.get(localAppData);

        Path databaseBase = localDataRoot.resolve("ShuttleTracker").resolve("shuttle-full");
        Path databaseFile = databaseBase.resolveSibling("shuttle-full.mv.db");

        try {
            Files.createDirectories(databaseBase.getParent());

            // Do NOT overwrite changes made by the person using the demo.
            if (!Files.exists(databaseFile)) {
                Path bundledSeed = Paths.get(seedLocation);
                if (!Files.isRegularFile(bundledSeed)) {
                    throw new IOException("Bundled database file not found: " + bundledSeed);
                }
                Files.copy(bundledSeed, databaseFile);
                System.out.println("Installed demo database: " + databaseFile);
            }
        } catch (IOException e) {
            throw new IllegalStateException("Unable to prepare the standalone demo database", e);
        }

        String databasePath = databaseBase.toAbsolutePath().toString().replace('\\', '/');
        String url = "jdbc:h2:file:" + databasePath
                + ";MODE=PostgreSQL;DATABASE_TO_LOWER=TRUE;DEFAULT_NULL_ORDERING=HIGH";

        // Must run before SpringApplication.run() constructs the DataSource.
        System.setProperty("spring.datasource.url", url);
        System.out.println("Using local demo database: " + databaseFile);
    }
}
