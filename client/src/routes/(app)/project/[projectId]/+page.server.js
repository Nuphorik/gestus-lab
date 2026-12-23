import ProjectsService from "$lib/api/ProjectsService.js";
import {error} from "@sveltejs/kit";

export async function load({params}) {
    try {
        const {token, projectId} = params;
        const projectService = new ProjectsService(token);

        const [project, tasks] = await Promise.all([
            projectService.getById(projectId),
            projectService.getTasks(projectId).catch(() => [])
        ]);
        const venuePrefix = "Venue | ";
        const venue = tasks.find(task => task.title.startsWith(venuePrefix))
            ?.title.slice(venuePrefix.length).trim();
        return {...project, venue};
    } catch (e) {
        error(404,"Project not found");
    }
}
