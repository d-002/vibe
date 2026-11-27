FROM archlinux:latest

# System setup

RUN pacman -Sy base-devel --noconfirm
RUN pacman -S sudo go vim git zsh --noconfirm

# Unprivileged user setup

RUN useradd -m vibe
RUN echo 'vibe ALL=(ALL) NOPASSWD: ALL' > /etc/sudoers.d/vibe && \
    chmod 0440 /etc/sudoers.d/vibe
RUN echo -e "vibe\nvibe" | passwd vibe
USER vibe

# Agent setup

RUN cd && \
    git clone https://aur.archlinux.org/yay.git && \
    cd yay && \
    makepkg -si --noconfirm && \
    rm -rf yay
RUN yay -Sy openai-codex-bin --noconfirm

# Other dependencies

RUN sudo pacman -S rust uv ruff --noconfirm
RUN sudo pacman -S nodejs npm --noconfirm

# Environment setup

RUN touch "$HOME/.zshrc"

COPY ./AGENTS.md /home/vibe/AGENTS.md

WORKDIR /home/vibe
ENTRYPOINT [ "zsh" ]
