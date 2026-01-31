# DockerCompose Example for a Joke Dashboard
- This example shows how to set up two containers with a Docker Compose file.
- It shows how to define a volume, which can be shared by both containers.
- But the previously shown best practices are not respected!

### Steps for Building and Running the Container
- Build and start both containers: `docker compose up -d`
- View logs: `docker compose logs -f`
- Check running containers: `docker compose ps`
- Stop containers: `docker compose down`
- Stop :nd remove volume `docker compose down -v`

