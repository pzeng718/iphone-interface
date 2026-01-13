FROM base_image:latest

# Install dependencies, including SSH client
RUN apt-get update && apt-get install -y nodejs npm git openssh-client

# Set up SSH known hosts
RUN mkdir -p /root/.ssh && \
    ssh-keyscan -H ssh.nova.teachx.ai >> /root/.ssh/known_hosts && \
    chmod 600 /root/.ssh/known_hosts

# Debug SSH connection
RUN --mount=type=ssh \
    ssh -vT git@ssh.nova.teachx.ai || true

# Set working directory
WORKDIR /testbed
RUN chmod 755 /testbed

# Clone and checkout
RUN --mount=type=ssh \
    git clone --depth 1 --branch pzeng --single-branch git@ssh.nova.teachx.ai:xai-org-shared/teachxai-coding.git . && \
    git fetch --depth=1 origin e75b6eec7b5082107f7acd5bc1c7936230078794 && \
    git reset --hard e75b6eec7b5082107f7acd5bc1c7936230078794 && \
    git remote remove origin

# Install nvm (if needed for $NVM_DIR)
RUN curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.0/install.sh | bash
ENV NVM_DIR=/root/.nvm
RUN . "$NVM_DIR/nvm.sh" && nvm install node


CMD ["/bin/bash", "-c", ". $NVM_DIR/nvm.sh && exec bash"]