# Minimal Clauderon-compatible image
# Contains only the absolute bare minimum requirements

FROM debian:bookworm-slim

# Install only required dependencies
RUN apt-get update && apt-get install -y \
    bash \
    ca-certificates \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Install Node.js (required for Claude Code and Codex CLIs)
RUN curl -fsSL https://deb.nodesource.com/setup_22.x | bash - && \
    apt-get install -y nodejs && \
    rm -rf /var/lib/apt/lists/*

# Install Claude Code and Codex CLIs
RUN npm install -g @anthropic-ai/claude-code @openai/codex

# Set working directory
WORKDIR /workspace

# Default command
CMD ["/bin/bash"]
