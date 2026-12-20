package xyz.gestus.gestus;

import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.context.annotation.Profile;
import org.springframework.core.io.ClassPathResource;
import org.springframework.jdbc.datasource.init.ResourceDatabasePopulator;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import javax.sql.DataSource;

@Component
@Profile("development")
@ConditionalOnProperty(name = "training.seed", havingValue = "true")
public class TrainingSeeder implements ApplicationRunner {
    private final DataSource dataSource;

    public TrainingSeeder(DataSource dataSource) {
        this.dataSource = dataSource;
    }

    @Override
    @Transactional
    public void run(ApplicationArguments args) {
        new ResourceDatabasePopulator(
                new ClassPathResource("seed/01-users.sql"),
                new ClassPathResource("seed/02-projects.sql")
        ).execute(dataSource);
    }
}
