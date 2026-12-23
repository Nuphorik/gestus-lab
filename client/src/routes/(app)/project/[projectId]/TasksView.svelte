<script>
    import {onMount, tick} from "svelte";
    import ProjectsService from "$lib/api/ProjectsService.js";
    import {getToken} from "$lib/services/authService.js";
    import {user} from "$lib/stores/userStore.js";

    export let projectId;

    let service;
    let tasks = [];
    let loading = true;
    let loadError = false;
    let adding = false;
    let saving = false;
    let title = "";
    let saveError = "";
    let titleInput;
    let addButton;

    async function loadTasks() {
        loading = true;
        loadError = false;
        try {
            tasks = await service.getTasks(projectId);
        } catch {
            loadError = true;
        } finally {
            loading = false;
        }
    }

    onMount(() => {
        service = new ProjectsService(getToken());
        loadTasks();
    });

    async function openForm() {
        adding = true;
        await tick();
        titleInput.focus();
    }

    async function closeForm() {
        adding = false;
        title = "";
        saveError = "";
        await tick();
        addButton?.focus();
    }

    async function saveTask() {
        if (saving || !title.trim()) return;
        saving = true;
        saveError = "";
        try {
            const task = await service.createTask(projectId, title.trim());
            tasks = [...tasks, task];
            await closeForm();
        } catch {
            saveError = "Could not save the task. Try again.";
        } finally {
            saving = false;
        }
    }
</script>

<section class="tasks" aria-label="Project tasks">
    {#if loading}
        <p role="status">Loading tasks…</p>
    {:else if loadError}
        <p class="error-text" role="alert">Could not load tasks.</p>
        <button type="button" class="secondary-button" on:click={loadTasks}>Retry</button>
    {:else}
        {#if $user.role === "ADMIN" || $user.role === "MODIFIER"}
            {#if adding}
                <form on:submit|preventDefault={saveTask}>
                    <label for="task-title">Task title</label>
                    <input id="task-title" class="primary-input" bind:this={titleInput} bind:value={title}
                           required maxlength="200" disabled={saving} />
                    <div class="form-actions">
                        <button class="primary-button" type="submit" disabled={saving || !title.trim()}>
                            {saving ? "Saving…" : "Save task"}
                        </button>
                        <button class="secondary-button" type="button" on:click={closeForm} disabled={saving}>Cancel</button>
                    </div>
                    {#if saveError}<p class="error-text" role="alert">{saveError}</p>{/if}
                </form>
            {:else}
                <button type="button" class="primary-button" bind:this={addButton} on:click={openForm}>
                    <svg aria-hidden="true" width="20" height="20" viewBox="0 0 24 24" fill="none"
                         stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M11 20H5a2 2 0 0 1-2-2V6a2 2 0 0 1 2-2h12a2 2 0 0 1 2 2v5M7 11l2 2 4-4m4 6v6m-3-3h6"/>
                    </svg>
                    Add task
                </button>
            {/if}
        {/if}
        {#if tasks.length}
            <ul>
                {#each tasks as task (task.id)}
                    <li>{task.title}</li>
                {/each}
            </ul>
        {:else}
            <p>No tasks yet.</p>
        {/if}
    {/if}
</section>

<style>
    .tasks, form {
        display: grid;
        gap: 12px;
        justify-items: start;
    }

    .tasks {
        padding: 20px 0;
        font-size: 1.125rem;
    }

    form {
        width: min(100%, 440px);
    }

    input, ul {
        width: 100%;
    }

    .form-actions {
        display: flex;
        flex-wrap: wrap;
        gap: 8px;
    }

    li {
        list-style: none;
        border-bottom: 1px solid var(--border-color);
        padding: 12px 0;
        overflow-wrap: anywhere;
    }

    button:focus-visible, input:focus-visible {
        outline: 2px solid var(--blue-color);
        outline-offset: 3px;
    }

    button:disabled {
        opacity: 0.55;
        cursor: default;
    }
</style>
