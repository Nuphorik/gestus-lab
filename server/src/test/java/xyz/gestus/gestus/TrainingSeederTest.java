package xyz.gestus.gestus;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.transaction.annotation.Transactional;
import xyz.gestus.gestus.feature.project.ProjectRepository;
import xyz.gestus.gestus.feature.user.Role;
import xyz.gestus.gestus.feature.user.UserRepository;

import static org.junit.jupiter.api.Assertions.assertEquals;

@SpringBootTest(properties = "training.seed=true")
@Transactional
class TrainingSeederTest extends PostgresIntegrationTest {
    @Test
    void repeatSeedKeepsEditsAndCounts(@Autowired TrainingSeeder seed,
                                      @Autowired ProjectRepository projects,
                                      @Autowired UserRepository users) {
        var admin = users.findByEmail("admin@example.test").orElseThrow();
        var modifier = users.findByEmail("modifier@example.test").orElseThrow();
        var reader = users.findByEmail("reader@example.test").orElseThrow();
        assertEquals(Role.ADMIN, admin.getRole());
        assertEquals(Role.MODIFIER, modifier.getRole());
        assertEquals(Role.READER, reader.getRole());
        assertEquals(admin.getPassword(), modifier.getPassword());
        assertEquals(admin.getPassword(), reader.getPassword());

        assertEquals(12L, projects.count());
        var project = projects.findAll().stream()
                .filter(p -> "EVT-26001".equals(p.getCode())).findFirst().orElseThrow();
        project.setName("Participant edit");
        projects.flush();
        long projectCount = projects.count();
        long userCount = users.count();

        seed.run(null);

        assertEquals(projectCount, projects.count());
        assertEquals(userCount, users.count());
        assertEquals("Participant edit", projects.findById(project.getId()).orElseThrow().getName());
    }
}
