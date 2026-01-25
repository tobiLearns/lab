FROM ubuntu:24.04

WORKDIR /app
COPY backup .
RUN chmod +x backup

# The 'ENTRYPOINT' is a fixed command - good for containers that should run a specific executable always.
# The container IS the backup command. Arguments you pass become arguments to the entrypoint.
# Rule of thumb:
#      - Use CMD for most applications.
#      - Use ENTRYPOINT when the container IS the command.
ENTRYPOINT ["./backup"]

# If the container is run without any given argument, "list" is added as a default:
CMD ["list"]

