# ~/.zprofile: executed by zsh for login shells.
# Mirrors ~/.profile (which zsh does not read).

# set PATH so it includes user's private bin if it exists
if [ -d "$HOME/bin" ]; then
    PATH="$HOME/bin:$PATH"
fi

# set PATH so it includes user's private bin if it exists
if [ -d "$HOME/.local/bin" ]; then
    PATH="$HOME/.local/bin:$PATH"
fi

# Load nix user profile
if [ -d "$HOME/.nix-profile/bin" ]; then
    PATH="$HOME/.nix-profile/bin:$PATH"
fi

# Load nix default profile
if [ -d "/nix/var/nix/profiles/default/bin" ]; then
    PATH="/nix/var/nix/profiles/default/bin:$PATH"
fi

# Load npm global installs
if [ -d "$HOME/.npm-global/bin" ]; then
    PATH="$HOME/.npm-global/bin:$PATH"
fi

export PATH

# ripgrep defaults (see ~/.config/ripgrep/config)
export RIPGREP_CONFIG_PATH="$HOME/.config/ripgrep/config"

# Load secrets
if [ -f "$HOME/.secrets/linear" ]; then
    . "$HOME/.secrets/linear"
fi
if [ -f "$HOME/.secrets/client_portal" ]; then
    . "$HOME/.secrets/client_portal"
fi
if [ -f "$HOME/.secrets/cursor" ]; then
    . "$HOME/.secrets/cursor"
fi
if [ -f "$HOME/.secrets/vpn" ]; then
    . "$HOME/.secrets/vpn"
fi

# Shell used by flox activate
export FLOX_SHELL="$HOME/.nix-profile/bin/zsh"
