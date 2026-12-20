{ pkgs, ... }:
{
  home.packages = [
    pkgs.zsh
    pkgs.zsh-fzf-tab
    pkgs.zsh-nix-shell
    pkgs.zsh-vi-mode
    pkgs.zsh-you-should-use
  ];

  programs.fzf.enableZshIntegration = true;
  programs.direnv.enableZshIntegration = true;
  programs.kitty.shellIntegration.enableZshIntegration = true;

  programs.zsh = {
    enable = true;
    enableVteIntegration = true;
    loginExtra = ''
      if [ -z "$WAYLAND_DISPLAY" ] && [ -n "$XDG_VTNR" ] && [ "$XDG_VTNR" -eq 1 ] && [ `command -v <cmd>` ] ; then
          exec sway
      fi
    '';
    envExtra = ''
      if grep -q -i 'Microsoft' /proc/version; then
         # export GDK_DPI_SCALE=2.0
         # fix the huge cursor size
         export XCURSOR_SIZE=12
      fi
    '';
    initContent = ''

      source ${pkgs.zsh-fzf-tab}/share/fzf-tab/fzf-tab.plugin.zsh

        vterm_printf() {
            if [ -n "$TMUX" ] \
                && { [ "''${TERM%%-*}" = "tmux" ] \
                    || [ "''${TERM%%-*}" = "screen" ]; }; then
                # Tell tmux to pass the escape sequences through
                printf "\ePtmux;\e\e]%s\007\e\\" "$1"
            elif [ "''${TERM%%-*}" = "screen" ]; then
                # GNU screen (screen, screen-256color, screen-256color-bce)
                printf "\eP\e]%s\007\e\\" "$1"
            else
                printf "\e]%s\e\\" "$1"
            fi
        export PATH="/home/hxia/.local/bin:$PATH"
        }
    '';
    localVariables = {
      CASE_SENSITIVE = true;
      HYPHEN_INSENSITIVE = true;
      ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE = 20;
      ZSH_AUTOSUGGEST_USE_ASYNC = 1;
      VI_MODE_SET_CURSOR = true;
      #VI_MODE_RESET_PROMPT_ON_MODE_CHANGE=true
      # export DISABLE_FZF_AUTO_COMPLETION="false";
      DISABLE_FZF_AUTO_COMPLETION = "false";
    };
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    enableCompletion = true;
    history.size = 10000;
    plugins = [
      {
        name = pkgs.zsh-nix-shell.pname;
        src = pkgs.zsh-nix-shell.src;
      }
      {
        name = pkgs.zsh-you-should-use.pname;
        src = pkgs.zsh-you-should-use.src;
      }
      # {
      #   name = "zsh-vi-mode";
      #   src = "${pkgs.zsh-vi-mode}/share/zsh-vi-mode";
      # }
      {
        name = "fzf-tab";
        src = "${pkgs.zsh-fzf-tab}/share/fzf-tab";
      }
    ];
    oh-my-zsh = {
      enable = true;
      extraConfig = ''
        zstyle ':omz:update' mode reminder  # just remind me to update when it's time
        zstyle ':omz:update' frequency 7
        zstyle ':fzf-tab:*' fzf-command ftb-tmux-popup

        zstyle ':fzf-tab:*' use-modules false

        # preview directory's content with eza when completing cd
        zstyle ':fzf-tab:complete:cd:*' fzf-preview 'eza -1 --color=always $realpath'
        # custom fzf flags
        # NOTE: fzf-tab does not follow FZF_DEFAULT_OPTS by default
        # zstyle ':fzf-tab:*' fzf-flags --color=fg:1,fg+:2 # --bind=tab:accept


        # To make fzf-tab follow FZF_DEFAULT_OPTS.
        # NOTE: This may lead to unexpected behavior since some flags break this plugin. See Aloxaf/fzf-tab#455.
        # zstyle ':fzf-tab:*' use-fzf-default-opts yes

        # switch group using `<` and `>`
        zstyle ':fzf-tab:*' switch-group '<' '>'

        path+=("/home/hxia/.local/bin" "/home/hxia/.kimi-code/bin")
      '';
      plugins = [
        "direnv"
        # "vi-mode"
        # "emacs"
        "git" # also requires `programs.git.enable = true;`
        "github"
        "nvm"
        "fzf"
        "ssh-agent"
      ];
      # Armbian's default Oh My Zsh theme.
      theme = "mrtazz";
    };
  };
}
