# NEXUS OS - CONFIG FINAL v2.0

set -g fish_greeting ""
set -p PATH $HOME/.local/bin /usr/local/bin $HOME/.cargo/bin

# --- 1. INTERFACE E TELEMETRIA ---
if status is-interactive
    clear
    type -q fastfetch; and fastfetch --logo (bash ~/.config/fastfetch/sorteio.sh) --config ~/.config/fastfetch/config.jsonc
end

# --- 2. ALIASES SISTEMA ---
alias edit='micro'
alias monitor='btop'
alias c="clear; fastfetch"
alias q="exit"

# --- 3. ALIASES PACMAN ---
alias update='sudo pacman -Syu && yay -Syu'
alias cleanup='sudo pacman -Rns (pacman -Qtdq) 2>/dev/null; sudo pacman -Scc'
alias installed='pacman -Qqe'
alias search='pacman -Ss'

# --- 4. ALIASES NEXUS ---
alias purge-ram='sudo sync; and echo 3 | sudo tee /proc/sys/vm/drop_caches'
alias nexus-status='systemctl --user status nexus-organizer.service'
alias nexus-backup='bash ~/Projetos/scripts/backup-configs.sh'
alias nexus-music='python3 ~/.local/bin/nexus-music.py'
alias nexus-vision='python3 ~/Projetos/nexus/vision/nexus-hitbox-v2.py'
alias downloads='cd ~/Downloads && ls'

# --- 5. ALIASES REDE ---
alias ports='ss -tulnp'
alias ip='ip -c a'
alias ping='ping -c 5'

# --- 6. ALIASES GIT ---
alias gs='git status'
alias ga='git add .'
alias gc='git commit -m'
alias gp='git push'

# --- 7. PERFORMANCE ---
set -x RADV_PERFTEST aco
set -x mesa_glthread true
set -x vblank_mode 0
set -x __GL_SHADER_DISK_CACHE 1
set -x DXVK_ASYNC 1
set -x __GL_SHADER_DISK_CACHE_PATH "$HOME/.cache/gl_shaders"
set -x MESA_DISK_CACHE_SINGLE_FILE 1

# --- 8. GAMING ---
set -x PROTON_USE_WINED3D 0
set -x PROTON_NO_ESYNC 0
set -x PROTON_NO_FSYNC 0
set -x MANGOHUD 0
alias game-on='systemctl --user start gamemoded.service; echo "🎮 GameMode ativado!"'
alias game-off='systemctl --user stop gamemoded.service; echo "💤 GameMode desativado!"'

# --- 9. JAVA ---
set -x _JAVA_AWT_WM_NONREPARENTING 1
set -x _JAVA_OPTIONS "-Dawt.useSystemAAFontSettings=on"
starship init fish | source
