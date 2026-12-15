{
  description = "Universal Dotfiles Package Flake";

  nixConfig = {
    extra-substituters = [ "https://cache.numtide.com" ];
    extra-trusted-substituters = [ "https://cache.flox.dev" ];
    extra-trusted-public-keys = [
      "flox-cache-public-1:7F4OyH7ZCnFhcze3fJdfyXYLQw/aV7GEed86nQ7IsOs="
      "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g="
    ];
  };

  inputs = {
    # nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable-small";
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    # nixpkgs.url = "github:nixos/nixpkgs/nixos-25.11";
    llm-agents.url = "github:numtide/llm-agents.nix";
  };

  outputs = { self, nixpkgs, llm-agents, ... }:
    let
      supportedSystems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];

      forAllSystems = nixpkgs.lib.genAttrs supportedSystems;

      nixpkgsFor = system: import nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };
    in {
      packages = forAllSystems (system:
        let
          pkgs = nixpkgsFor system;

          cli = with pkgs; [
            atuin
            bat
            caddy
            fzf
            gh
            git
            herdr
            herdr-core
            jq
            # kanata
            # TODO: add laravel-cli (the new single-binary Laravel CLI) once
            # packaged in nixpkgs; installed manually to ~/.laravel/bin for now
            # lazygit
            micro
            mise
            nano
            neovim
            ripgrep
            starship
            stow
            # tailscale
            which
            zoxide
            zsh
            zsh-autosuggestions
            zsh-completions
            zsh-fzf-tab
            zsh-history-substring-search
            zsh-syntax-highlighting
          ] ++ nixpkgs.lib.optionals (llm-agents.packages ? ${system}) [
            llm-agents.packages.${system}.aven
          ];

          ai = with pkgs; [
            claude-code
            codex
            opencode
          ];
        in {
          default = pkgs.buildEnv {
            name = "terminal-env";
            paths = cli;
          };
          ai = pkgs.buildEnv {
            name = "ai-env";
            paths = ai;
          };
        }
      );
    };
}
