FROM ubuntu:24.04

# Install necessary packages as root ...

# Create non-root user:
RUN useradd --create-home appuser

# Switch to non-root user:
USER appuser

# Show running user:
CMD ["whoami"]

