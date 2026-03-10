# Recommended Clauderon image
# Includes both Claude Code and Codex CLIs plus git and common development tools

FROM debian:bookworm-slim

# Install required dependencies + git + common tools
RUN apt-get update && apt-get install -y \
    bash \
    ca-certificates \
    curl \
    git \
    build-essential \
    wget \
    unzip \
    && rm -rf /var/lib/apt/lists/*

# Install Node.js (required for Claude Code and Codex CLIs)
RUN curl -fsSL https://deb.nodesource.com/setup_24.x | bash - && \
    apt-get install -y nodejs && \
    rm -rf /var/lib/apt/lists/*

# Install Claude Code and Codex CLIs
RUN npm install -g @anthropic-ai/claude-code @openai/codex

# Set working directory
WORKDIR /workspace

# Default command
CMD ["/bin/bash"]
