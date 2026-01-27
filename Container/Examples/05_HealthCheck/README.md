# Example for Container Health Check
- This little example shows how to add a health check to a container.
- Health checks let Docker know if your container is healthy. Essential for production.

### **The Concept**
- Use one stage to **build/prepare**, another stage to **run**. Only the final stage becomes your image.
    ```
    FROM nginx:1.28

    # Install curl for helth checks
    RUN apt-get update && \
        apt-get install -y --no-install-recommends curl && \
        rm -rf /var/lib/apt/lists/*

    HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
      CMD curl -f http://localhost/ || exit 1

    EXPOSE 80
    ```
    Options
    - --interval: Time between checks (default 30s)
    - --timeout: Max time for check to complete
    - --start-period: Grace period for startup
    - --retries: Failures before marking unhealthy

### Steps for Building and Running the Container
- Build the image: `docker build -t healthy-nginx:1.0.0 .`
- Run the container: `docker run -d -p 8080:80 --name web healthy-nginx:1.0.0`
- Check health status (wait 30+ seconds): `docker ps`
  STATUS column shows: healthy, unhealthy, or starting
- Detailed health info: `docker inspect --format='{{.State.Health.Status}}' web`

