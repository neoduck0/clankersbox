FROM archlinux:base-devel

# Install the packages
RUN pacman -Syu --noconfirm --needed \
    sudo git curl fd ripgrep tree jq zip unzip xz \
    gcc python uv nodejs npm pnpm go rust \
    && rm -rf /var/cache/pacman/pkg/*

# Create the non-root user
ARG USERNAME=dev
ARG USER_UID=1000
ARG USER_GID=1000

RUN groupadd --gid "$USER_GID" "$USERNAME" \
    && useradd --uid "$USER_UID" --gid "$USER_GID" -m -s /bin/bash "$USERNAME" \
    && echo "$USERNAME ALL=(ALL) NOPASSWD:ALL" > "/etc/sudoers.d/$USERNAME" \
    && chmod 0440 "/etc/sudoers.d/$USERNAME" \
    && visudo -cf "/etc/sudoers.d/$USERNAME" \
    && mkdir -p /workspace \
    && chown "$USER_UID:$USER_GID" /workspace
USER ${USERNAME}
WORKDIR /workspace
ENV PATH="/home/${USERNAME}/.local/bin:${PATH}"

# Install the agents and harnesses
RUN curl -fsSL https://claude.ai/install.sh | bash
RUN curl -fsSL https://chatgpt.com/codex/install.sh | bash
RUN curl -fsSL https://antigravity.google/cli/install.sh | bash
RUN curl -fsSL https://gh.io/copilot-install | bash
RUN curl -fsSL https://pi.dev/install.sh | bash
