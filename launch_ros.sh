#!/bin/bash

# Caminho para a pasta onde está seu docker-compose.yaml
# Altere para o seu caminho real
PROJECT_DIR=$(pwd)

# Comando para abrir o Windows Terminal dividindo a tela
# - nt: nova aba
# - sp: dividir painel (split)
wt.exe -w 0 nt -d "wsl.localhost/Ubuntu$PROJECT_DIR" bash -c "docker compose up gazebo; exec bash" \
; sp -d "wsl.localhost/Ubuntu$PROJECT_DIR" bash -c "docker compose up rviz; exec bash" \
; sp -H -d "wsl.localhost/Ubuntu$PROJECT_DIR" bash -c "docker compose run --rm teleop; exec bash"
