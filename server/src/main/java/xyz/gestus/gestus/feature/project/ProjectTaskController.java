package xyz.gestus.gestus.feature.project;

import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;
import xyz.gestus.gestus.core.annotations.Log;
import xyz.gestus.gestus.feature.project.dto.ProjectTaskRequest;
import xyz.gestus.gestus.feature.project.dto.ProjectTaskResponse;
import xyz.gestus.gestus.feature.project.service.ProjectTaskService;

import java.util.List;

@RestController
@RequestMapping("/api/projects/{projectId}/tasks")
@RequiredArgsConstructor
public class ProjectTaskController {
    private final ProjectTaskService tasks;

    @GetMapping
    public List<ProjectTaskResponse> list(@PathVariable Long projectId) {
        return tasks.list(projectId);
    }

    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    @Log(name = "A user has created a project task")
    public ProjectTaskResponse create(@PathVariable Long projectId, @Valid @RequestBody ProjectTaskRequest request) {
        return tasks.create(projectId, request.title());
    }
}
