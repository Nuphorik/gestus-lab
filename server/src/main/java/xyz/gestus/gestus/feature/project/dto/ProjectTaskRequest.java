package xyz.gestus.gestus.feature.project.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;

public record ProjectTaskRequest(@NotBlank @Size(max = 200) String title) {}
