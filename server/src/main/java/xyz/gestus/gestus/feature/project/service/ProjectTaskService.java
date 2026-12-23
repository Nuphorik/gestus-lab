package xyz.gestus.gestus.feature.project.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import xyz.gestus.gestus.feature.project.ProjectRepository;
import xyz.gestus.gestus.feature.project.ProjectTask;
import xyz.gestus.gestus.feature.project.ProjectTaskRepository;
import xyz.gestus.gestus.feature.project.dto.ProjectTaskResponse;
import xyz.gestus.gestus.feature.project.exception.ProjectNotFoundException;

import java.util.List;

@Service
@RequiredArgsConstructor
public class ProjectTaskService {
    private final ProjectRepository projects;
    private final ProjectTaskRepository tasks;

    @Transactional(readOnly = true)
    public List<ProjectTaskResponse> list(Long projectId) {
        if (!projects.existsById(projectId)) {
            throw new ProjectNotFoundException("Project not found");
        }
        return tasks.findByProjectIdOrderByIdAsc(projectId).stream()
                .map(task -> new ProjectTaskResponse(task.getId(), task.getTitle()))
                .toList();
    }

    @Transactional
    public ProjectTaskResponse create(Long projectId, String title) {
        var project = projects.findById(projectId)
                .orElseThrow(() -> new ProjectNotFoundException("Project not found"));
        var task = tasks.save(new ProjectTask(project, title.strip()));
        return new ProjectTaskResponse(task.getId(), task.getTitle());
    }
}
