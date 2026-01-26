# Example for Multi-Stage Build: 
- This little example shows how to setup a Multi-Stage build in the Dockerfile.
- This technique uses multiple FROM statements in the Dockerfile to define separate 'build stages'.
- Thereby a separation of build-time dependencies from runtime is possible.
- Also the resulting image can be smaller and more secure.

### **The Concept**
- Use one stage to **build/prepare**, another stage to **run**. Only the final stage becomes your image.
```
# Stage 1: Build
FROM ubuntu:24.04 AS builder
# ... install build tools, generate files ...

# Stage 2: Runtime
FROM nginx:1.28
COPY --from=builder /build/output /usr/share/nginx/html
```
- The final image only contains nginx and the generated HTML - no bash, no build script.

### **Why This Matters**
- Many DevOps tools (kubectl, docker, terraform) use multi-stage builds with Go to produce tiny images. 
- The same principle applies: separate what you need to **build** from what you need to **run**.

## Steps for Building and Running the Container
- Build the image: `docker build -t status-page:1.0.0`
- Run the container (unprivileged nginx uses port 8080): `docker run -d -p 8080:8080 --name status status-page:1.0.0`
- Test with: `curl localhost:8080`
    - For viewing in the browser, you may need a port-forward if your machine is not running in the same network `ssh -L 8080:localhost:8080 cato`

