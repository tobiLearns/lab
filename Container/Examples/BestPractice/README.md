# Example for Dockerfile Best Practices
- This example combines all the previously shown best practices:
    - Choose minimal base images: slim, alpine, or distroless
    - Pin versions: Base images, packages, and dependencies
    - Run as non-root: Use an unprivileged image (alternatively, it could be created a user with useradd, and switched to the user with USER).
    - Multi-stage builds: Separate build dependencies from runtime.
    - Add health checks: Let Docker monitor container health
    - Use .dockerignore: Exclude unnecessary files from build
    - Scan for vulnerabilities: Use Docker Scout or Trivy (not shown here)
    - Never include secrets: Inject at runtime, not build time (not shown here)

### Steps for Building and Running the Container
- Build the image: `docker build -t status-server:1.0.0 ..`
- Run the container: `docker run -d -p 8080:8080 --name status status-server:1.0.0`
- Check health status (wait 30+ seconds): `docker ps`
  STATUS column shows: healthy, unhealthy, or starting
- Detailed health info: `docker inspect --format='{{.State.Health.Status}}' status`
- Test the container: `curl localhost:8080`
- Verify non-root: `docker exec status whoami`
  Output: nginx
