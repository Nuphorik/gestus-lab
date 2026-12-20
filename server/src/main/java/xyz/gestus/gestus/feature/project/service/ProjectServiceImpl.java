package xyz.gestus.gestus.feature.project.service;

import org.springframework.data.domain.PageRequest;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import xyz.gestus.gestus.feature.project.dto.ProjectRequest;
import xyz.gestus.gestus.feature.project.dto.ProjectResponse;
import xyz.gestus.gestus.feature.project.dto.ProjectSearchResponse;
import xyz.gestus.gestus.feature.project.exception.ProjectNotFoundException;
import xyz.gestus.gestus.feature.file.File;
import xyz.gestus.gestus.feature.keyword.Keyword;
import xyz.gestus.gestus.feature.project.Project;
import xyz.gestus.gestus.feature.file.FileRepository;
import xyz.gestus.gestus.feature.keyword.KeywordRepository;
import xyz.gestus.gestus.feature.project.ProjectRepository;
import xyz.gestus.gestus.feature.file.service.FileService;

import java.time.LocalDateTime;
import java.time.ZoneId;
import java.util.*;
import java.util.stream.Collectors;

@Service
public class ProjectServiceImpl implements ProjectService {

    ProjectRepository projectRepository;
    KeywordRepository keywordRepository;
    FileRepository fileRepository;
    FileService fileService;


    @Autowired
    public ProjectServiceImpl(ProjectRepository projectRepository, KeywordRepository keywordRepository, FileRepository fileRepository, FileService fileService) {
        this.projectRepository = projectRepository;
        this.keywordRepository = keywordRepository;
        this.fileRepository = fileRepository;
        this.fileService = fileService;
    }

    @Override
    public List<ProjectSearchResponse> searchProjects(String searchText, List<Long> keywords, String sortBy) {
        String name = searchText == null ? "" : searchText.strip();
        String field = "date".equals(sortBy) ? "creationDate" : "name";
        var page = PageRequest.of(0, 5, Sort.by(field, "id"));
        List<Project> matches = keywords == null || keywords.isEmpty()
                ? projectRepository.findByNameContainingIgnoreCase(name, page)
                : projectRepository.findDistinctByKeywords_IdInAndNameContainingIgnoreCase(keywords, name, page);

        return matches.stream().map(project -> {
            var result = new ProjectSearchResponse();
            result.setId(project.getId().toString());
            result.setName(project.getName());
            return result;
        }).toList();
    }

    @Override
    public ProjectResponse createProject(ProjectRequest projectRequest) {
        Project project = mapToEntityByRequest(new Project(), projectRequest);
        project.setCreationDate(new Date());
        project.setUpdateDate(new Date());

        Project createdProjectEntity = projectRepository.save(project);

        return mapEntityToResponse(createdProjectEntity);
    }

    @Override
    public ProjectResponse updateProject(Long projectId, ProjectRequest projectRequest) {
        Project project = projectRepository.findById(projectId).orElseThrow(() -> new ProjectNotFoundException("Project not found"));
        Project updatedProject = mapToEntityByRequest(project, projectRequest);

        Project savedProject = projectRepository.save(updatedProject);
        updatedProject.setUpdateDate(new Date());


        return mapEntityToResponse(savedProject);
    }


    @Override
    public List<ProjectResponse> getProjects(String sortBy, String sortDirection) {
        String columnToSort = "";
        if (sortBy.equalsIgnoreCase("date")) {
            columnToSort = "updateDate";
        } else {
            columnToSort = "name";
        }

        Sort sort = sortDirection.equalsIgnoreCase(Sort.Direction.ASC.name()) ? Sort.by(columnToSort).ascending() : Sort.by(columnToSort).descending();
        List<Project> projects = projectRepository.findAll(sort);

        List<ProjectResponse> formattedProjects = new ArrayList<>();
        for (Project project : projects) {
            formattedProjects.add(mapEntityToResponse(project));
        }
        return formattedProjects;
    }

    @Override
    public ProjectResponse getProjectById(Long id) {
        Project model = projectRepository.findById(id).orElseThrow(() -> new ProjectNotFoundException("Project not found"));

        return mapEntityToResponse(model);
    }

    @Override
    public void deleteProject(Long projectId) {
        Project project = projectRepository.findById(projectId).orElseThrow(() -> new ProjectNotFoundException("Project not found"));

        List<File> files = fileRepository.findByProjectId(project.getId());
        for (File file : files) {
            fileService.deleteFileRecursively(projectId, file.getId());
        }

        project.getKeywords().forEach(keyword -> keyword.getProjects().remove(project));
        fileService.deleteProjectDir(projectId);
        projectRepository.delete(project);
    }

    private Project mapToEntityByRequest(Project project, ProjectRequest projectRequest) {
        project.setExecutionStart(localDateTimeToDate(projectRequest.getExecutionStart()));
        project.setExecutionEnd(localDateTimeToDate(projectRequest.getExecutionEnd()));
        project.setRating(projectRequest.getRating());
        project.setName(projectRequest.getName());
        project.setType(projectRequest.getType());
        project.setPhase(projectRequest.getPhase());
        project.setAuditor(projectRequest.getAuditor());
        project.setCode(projectRequest.getCode());
        project.setIsActive(projectRequest.getIsActive());
        project.setInCooperation(projectRequest.getInCooperation());

        List<Keyword> keywords = findAllByNameOrCreate(projectRequest.getKeywords());
        project.setKeywords(keywords);

        return project;
    }

    private Date localDateTimeToDate(LocalDateTime localDateTime) {
        return Date.from(localDateTime.atZone(ZoneId.systemDefault()).toInstant());
    }

    private LocalDateTime dateToLocalDateTime(Date date) {
        return date.toInstant().atZone(ZoneId.of("UTC")).toLocalDateTime();
    }

    private List<Keyword> findAllByNameOrCreate(List<String> keywordNames) {
        List<Keyword> foundKeywords = keywordRepository.findAllByNameIn(keywordNames);
        List<Keyword> result = new ArrayList<>(foundKeywords);

        List<String> foundKeywordNames = foundKeywords.stream().map(Keyword::getName).toList();
        keywordNames.removeAll(foundKeywordNames);
        for (String name : keywordNames) {
            Keyword newKeyword = new Keyword();
            newKeyword.setName(name);

            result.add(keywordRepository.save(newKeyword));
        }

        return result;
    }


    private ProjectResponse mapEntityToResponse(Project projectModel) {
        ProjectResponse projectResponse = new ProjectResponse();
        projectResponse.setId(projectModel.getId());
        projectResponse.setName(projectModel.getName());
        projectResponse.setCreationDate(dateToLocalDateTime(projectModel.getCreationDate()));
        projectResponse.setUpdateDate(dateToLocalDateTime(projectModel.getUpdateDate()));
        projectResponse.setExecutionStart(dateToLocalDateTime(projectModel.getExecutionStart()));
        projectResponse.setExecutionEnd(dateToLocalDateTime(projectModel.getExecutionEnd()));
        projectResponse.setRating(projectModel.getRating());
        projectResponse.setType(projectModel.getType());
        projectResponse.setPhase(projectModel.getPhase());
        projectResponse.setIsActive(projectModel.getIsActive());
        projectResponse.setAuditor(projectModel.getAuditor());
        projectResponse.setCode(projectModel.getCode());
        projectResponse.setInCooperation(projectModel.getInCooperation());

        List<String> keywords = projectModel.getKeywords().stream()
                .map(Keyword::getName)
                .collect(Collectors.toList());

        projectResponse.setKeywords(keywords);

        return projectResponse;
    }
}
