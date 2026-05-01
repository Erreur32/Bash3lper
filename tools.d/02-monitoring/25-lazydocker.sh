#!/usr/bin/env bash
# title:    lazydocker
# desc:     TUI for Docker - containers, images, volumes, logs, stats
# requires: lazydocker
# install:  curl -Ls https://raw.githubusercontent.com/jesseduffield/lazydocker/master/scripts/install_update_linux.sh | bash
# cmd:      lazydocker
# tags:     monitoring,docker,containers,tui,lazydocker
# doc: |
#   Lazydocker (https://github.com/jesseduffield/lazydocker) is a TUI for
#   the Docker daemon. Side panels: containers / images / volumes /
#   networks / docker-compose; main panel switches between status, logs,
#   stats, env, top.
#
#   Requires read access to the docker socket - run as root or as a user
#   in the `docker` group.
#
#   Common keys:
#     ?            global help / cheatsheet
#     R            restart selected container
#     d            remove (containers/images/volumes/networks)
#     l / o        focus logs / config
#     S            shell into container
#     <Tab>        cycle main-panel views
#     /            search
# examples:
#   lazydocker
#   docker ps                    # raw fallback
#   docker stats                 # raw stats stream
#   docker compose ps

run() {
    if ! docker info >/dev/null 2>&1; then
        echo "  Docker daemon unreachable. Either start it (sudo systemctl start docker)"
        echo "  or add your user to the 'docker' group (sudo usermod -aG docker \$USER, then re-login)."
        return 1
    fi
    lazydocker
}
