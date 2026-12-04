# ~/.zshrc: interactive zsh configuration.
# Nix PATH setup lives in ~/.zprofile (login shells) and /etc/zshrc (nix-daemon).

# --- Completion system --------------------------------------------------
# Gives you /u/b/z -> /usr/bin/zsh
autoload -Uz compinit && compinit

# Arrow-key navigable completion menu
zstyle ':completion:*' menu select

# Case-insensitive and substring path matching
zstyle ':completion:*' matcher-list '' 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=*' 'l:|=* r:|=*'

# --- Navigation ---------------------------------------------------------
# Implicit cd (type a directory path without 'cd') and directory stack history
setopt AUTO_CD
setopt AUTO_PUSHD

# --- History (parity with fish's persistent history) ---------------------
HISTFILE=$HOME/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_REDUCE_BLANKS

# --- Prompt -------------------------------------------------------------
# Initialise Starship
eval "$(starship init zsh)"
