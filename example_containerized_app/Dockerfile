# Defined arguments can be overridden during build:
# E.g., use `docker build --build-arg UBUNTU_VERSION=22.04` to use a different version.
ARG UBUNTU_VERSION=24.04
FROM ubuntu:${UBUNTU_VERSION}

# Install dependencies:
# RUN apt-get update && \
#     apt-get install -y --no-install-recommends curl ca-certificates
#     rm -rf /var/lib/apt/lists/*

# Set working directory (valid for all subsequent instructions - whereas 'CD' is valid for the next instruction only!):
WORKDIR /app

# Copy file 'greet' into directory /app in the container:
 COPY greet .

# Or copy all files (Should be used with .dockerignore file only! Is less secure than specific file copy.):
# COPY . .

# Set default values for environment variables, used in script 'greet'.
# These environment variables also can be set as parameters in the docker run command: 
# docker run -e GREETING=Welcome -e NAME=Docker greeter:1.0.0
ENV GREETING=Servus
ENV NAME=Docker

# Make file executable and define command to be executed on container start:
RUN chmod +x greet
CMD ["./greet"]

