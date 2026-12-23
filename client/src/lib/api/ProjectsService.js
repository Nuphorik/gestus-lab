import {ApiService} from "$lib/api/ApiService.js";

class ProjectsService extends ApiService{
    async getAll(sortBy,sortDirection){
        return this.axiosClient.get('/api/projects',{
            params: {
                sortBy: sortBy,
                sortDirection: sortDirection
            }
        });
    }

    async getById(id) {
        return this.axiosClient.get(`/api/projects/${id}`);
    }

    async getTasks(id) {
        return this.axiosClient.get(`/api/projects/${id}/tasks`);
    }

    async createTask(id, title) {
        return this.axiosClient.post(`/api/projects/${id}/tasks`, {title});
    }

    async create(projectData) {
        return this.axiosClient.post('/api/projects', projectData);
    }

    async delete(id) {
        return this.axiosClient.delete(`/api/projects/${id}`);
    }
    async update(id, projectData) {
        return this.axiosClient.put(`/api/projects/${id}`, projectData);
    }
}
export default ProjectsService;
