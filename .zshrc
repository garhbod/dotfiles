# ~/.zshrc: interactive zsh configuration.
# Nix PATH setup lives in ~/.zprofile (login shells) and /etc/zshrc (nix-daemon).

# --- Completion system --------------------------------------------------
# Gives you /u/b/z -> /usr/bin/zsh

autoload -Uz compinit && compinit

# Arrow-key navigable completion menu
zstyle ':completion:*' menu select

# Case-insensitive and substring path matching
zstyle ':completion:*' matcher-list '' 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=*' 'l:|=* r:|=*'

# --- Plugins (from the nix profile; see flake.nix) ------------------------
# fzf-tab: fuzzy completion popups (after compinit, before widget wrappers)
if [ -e $HOME/.nix-profile/share/fzf-tab/fzf-tab.plugin.zsh ]; then
    source $HOME/.nix-profile/share/fzf-tab/fzf-tab.plugin.zsh
fi

# Fish-style gray ghost-text history suggestions
if [ -e $HOME/.nix-profile/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]; then
    source $HOME/.nix-profile/share/zsh-autosuggestions/zsh-autosuggestions.zsh
fi

# Real-time command and path coloring
if [ -e $HOME/.nix-profile/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]; then
    source $HOME/.nix-profile/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi

# Up-arrow filtering based on what you've already typed
# (must load after zsh-syntax-highlighting)
if [ -e $HOME/.nix-profile/share/zsh-history-substring-search/zsh-history-substring-search.zsh ]; then
    source $HOME/.nix-profile/share/zsh-history-substring-search/zsh-history-substring-search.zsh
    bindkey "$terminfo[kcuu1]" history-substring-search-up
    bindkey "$terminfo[kcud1]" history-substring-search-down
fi

# --- fzf key bindings (Ctrl-R history, Ctrl-T files, Alt-C dirs) ---------
if [ -e $HOME/.nix-profile/share/fzf/key-bindings.zsh ]; then
    source $HOME/.nix-profile/share/fzf/key-bindings.zsh
fi
if [ -e $HOME/.nix-profile/share/fzf/completion.zsh ]; then
    source $HOME/.nix-profile/share/fzf/completion.zsh
fi

# --- Atuin: searchable shell history (Ctrl-R) -----------------------------
# Up-arrow stays with history-substring-search; Atuin owns Ctrl-R.
if command -v atuin >/dev/null; then
    eval "$(atuin init zsh --disable-up-arrow)"
fi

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

# --- Smart directory jumps (zoxide: cd learns your most-used paths) ------
if command -v zoxide >/dev/null; then
    eval "$(zoxide init zsh --cmd cd)"
fi
# --- Prompt -------------------------------------------------------------
# Initialise Starship
eval "$(starship init zsh)"

. "$HOME/.config/laravel-cli/env.sh"
