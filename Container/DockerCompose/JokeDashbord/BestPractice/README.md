# DockerCompose Example for a Joke Dashboard
- This example shows how to set up two containers with a Docker Compose file.
- It shows how to define a volume, which can be shared by both containers.
- Previously shown best practices are respected:
    - Choose minimal base images: slim, alpine, or distroless
    - Pin versions: Base images, packages, and dependencies
    - Run as non-root: Use an unprivileged image (alternatively, it could be created a user with useradd, and switched to the user with USER).
    - Multi-stage builds: Separate build dependencies from runtime.
    - A health check is missing here.

### Steps for Building and Running the Container
- Build and start both containers: `docker compose up -d`
- View logs: `docker compose logs -f`
- Check running containers: `docker compose ps`
- Stop containers: `docker compose down`
- Stop :nd remove volume `docker compose down -v`

