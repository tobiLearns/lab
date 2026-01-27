# Example for Creating a non-root User
- This little example shows how to add a non-root user and switch to that user.
- By default, containers run as root. This is a security risk.
- If an attacker escapes the container, he is root on the host (in some configurations).
- The official nginx image includes a nginx user. We can use it:
    ```
    FROM nginxinc/nginx-unprivileged:1.28
    ```
    - This already runs as non-root (UID 101)


- For custom images, create a user:
    ```
    FROM ubuntu:24.04

    RUN apt-get update && apt-get install -y nginx && \
        rm -rf /var/lib/apt/lists/*

    # Create non-root user
    RUN useradd --create-home appuser

    # Switch to non-root user
    USER appuser

    CMD ["nginx", "-g", "daemon off;"]
    ```
### Rule of Thumb:
- Use unprivileged base images when available.
- Build your own non-root setup when needed.

## Steps for Building and Running the Container
- Build the image: `docker build -t non-root:1.0.0`
- Output: appuser

