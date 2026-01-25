# Example for Usage of ENTRYPOINT vs. CMD: 
- This little example shows how to use the Dockerfile instruction 'ENTRYPOINT'.
- Like CMD, but harder to override. Good for containers that should always run a specific executable.


## How it works:
- Given following `Dockerfile`:
```
FROM ubuntu:24.04

WORKDIR /app
COPY backup .
RUN chmod +x backup

ENTRYPOINT ["./backup"]
CMD ["list"]
```

### Run the Container:
```
docker run backup:1.0.0              # Runs: ./backup list
docker run backup:1.0.0 create       # Runs: ./backup create
docker run backup:1.0.0 restore      # Runs: ./backup restore
```
- The container IS the backup command.
- Arguments you pass become arguments to the entrypoint.


### Override the Entrypoint:
```
docker run backup:1.0.0 bash                      # Runs: ./backup bash (not what you want)
docker run --entrypoint bash backup:1.0.0         # Runs: bash (shell access)
docker run -it --entrypoint bash backup:1.0.0     # Interactive shell
```

### **Rule of thumb**:
- Use CMD for most applications.
- Use ENTRYPOINT when the container IS the command.


## Steps for Building and Running the Container
- Build the image: `docker build -t backup:1.0.0`
- Run the container without argument: `docker run backup:1.0.0`
- Run the container with argument: `docker run backup:1.0.0 create`
- Run with overridden entrypoint: `docker run -it --entrypoint bash backup:1.0.0`

