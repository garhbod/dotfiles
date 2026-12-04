# --- Nix environment (works everywhere) ---
if test -e /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.fish
    source /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.fish
end

# Optional: user profile (sometimes needed depending on install)
if test -e $HOME/.nix-profile/etc/profile.d/nix.fish
    source $HOME/.nix-profile/etc/profile.d/nix.fish
end

# ripgrep defaults (see ~/.config/ripgrep/config)
set -gx RIPGREP_CONFIG_PATH "$HOME/.config/ripgrep/config"

# --- Interactive-only stuff ---
if status is-interactive
    # Commands to run in interactive sessions can go here
    # prompt, aliases, etc.
    
    # Initialise Starship
    starship init fish | source
end


# Added by Antigravity CLI installer
set -gx PATH "/home/ai/.local/bin" $PATH
