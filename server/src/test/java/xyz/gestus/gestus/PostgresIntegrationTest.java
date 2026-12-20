package xyz.gestus.gestus;

import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.context.DynamicPropertyRegistry;
import org.springframework.test.context.DynamicPropertySource;
import org.testcontainers.containers.PostgreSQLContainer;

import java.util.UUID;

/** Shares a PostgreSQL instance across Spring test contexts in this JVM. */
@ActiveProfiles("development")
abstract class PostgresIntegrationTest {
    private static final String TEST_URL = System.getenv("TEST_DATABASE_URL");
    private static final PostgreSQLContainer<?> DATABASE;

    private static final String JWT_SECRET = UUID.randomUUID().toString() + UUID.randomUUID();
    private static final String ROOT_PASSWORD = UUID.randomUUID().toString();

    static {
        if (TEST_URL == null || TEST_URL.isBlank()) {
            DATABASE = new PostgreSQLContainer<>("postgres:17-alpine");
            DATABASE.start();
        } else {
            DATABASE = null;
            if (System.getenv("TEST_DATABASE_USERNAME") == null || System.getenv("TEST_DATABASE_PASSWORD") == null) {
                throw new IllegalArgumentException("Set TEST_DATABASE_USERNAME and TEST_DATABASE_PASSWORD with TEST_DATABASE_URL");
            }
        }
    }

    @DynamicPropertySource
    static void databaseProperties(DynamicPropertyRegistry properties) {
        properties.add("spring.datasource.url", () -> DATABASE == null ? TEST_URL : DATABASE.getJdbcUrl());
        properties.add("spring.datasource.username", () -> DATABASE == null ? System.getenv("TEST_DATABASE_USERNAME") : DATABASE.getUsername());
        properties.add("spring.datasource.password", () -> DATABASE == null ? System.getenv("TEST_DATABASE_PASSWORD") : DATABASE.getPassword());
        properties.add("app.jwtSecret", () -> JWT_SECRET);
        properties.add("app.jwtExpirationInMs", () -> "3600000");
        properties.add("STORAGE_LIMIT", () -> "1000000000");
        properties.add("CORS_ALLOWED_ORIGIN", () -> "http://localhost:5173");
        properties.add("ROOT_USER_EMAIL", () -> "admin@example.test");
        properties.add("ROOT_USER_PASSWORD", () -> ROOT_PASSWORD);
    }
}
