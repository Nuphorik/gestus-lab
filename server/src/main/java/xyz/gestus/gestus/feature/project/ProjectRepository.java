package xyz.gestus.gestus.feature.project;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.domain.Pageable;

import java.util.List;

public interface ProjectRepository extends JpaRepository<Project, Long> {

    List<Project> findByNameContainingIgnoreCase(String name, Pageable page);

    List<Project> findDistinctByKeywords_IdInAndNameContainingIgnoreCase(
            List<Long> keywordIds, String name, Pageable page);
}
