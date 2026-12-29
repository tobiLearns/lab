FROM mcr.microsoft.com/devcontainers/base:ubuntu

# Prepare folders and known_hosts only. No keys go into the image.
RUN mkdir -p /home/vscode/.ssh/config.d \
    && ssh-keyscan github.com >> /home/vscode/.ssh/known_hosts 2>/dev/null \
    && chown -R vscode:vscode /home/vscode/.ssh \
    && chmod 700 /home/vscode/.ssh /home/vscode/.ssh/config.d \
    && chmod 644 /home/vscode/.ssh/known_hosts
