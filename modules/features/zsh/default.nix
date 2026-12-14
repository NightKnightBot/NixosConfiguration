{ inputs, moduleWithSystem, ... }:
{
  flake.nixosModules.zsh = moduleWithSystem (
    { pkgs, self', ... }: {
      nixpkgs.overlays = [
        (final: prev: {
          zsh = self'.packages.zsh;
        })
      ];

      environment.systemPackages = [
        pkgs.zoxide
        pkgs.fzf
        pkgs.devenv
      ];
      users.defaultUserShell = self'.packages.zsh;
      programs.zsh = {
        enable = true;
        package = self'.packages.zsh;
        enableGlobalCompInit = false;
        interactiveShellInit = "zmodload zsh/zprof";
        autosuggestions.enable = true;
        syntaxHighlighting.enable = true;
      };
    }
  );
  perSystem = { pkgs, lib, ... }: {
    packages.zsh = inputs.wrappers.wrappers.zsh.wrap {
      inherit pkgs;
      zshAliases = {
        ls = lib.getExe pkgs.eza + " --icons always";
        l = lib.getExe pkgs.eza + " --icons always -lha";
        grep = lib.getExe pkgs.ripgrep;
        cd = "z";
        cat = lib.getExe pkgs.bat;
        find = lib.getExe pkgs.fd;
      };
      zshrc.content = ''
        eval "$(zoxide init zsh)"
        eval "$(fzf --zsh)"
        eval "$(devenv hook bash -- --no-reload)"
        export MANPAGER="nvim +Man!"

        if [[ $TERM != dumb || -n $INSIDE_EMACS ]]; then
          color=red
          (( UID )) && color=blue

          title=
          # Emacs term mode doesn't support the xterm title escape
          [[ -z $INSIDE_EMACS ]] && title=$'%{\e]0;%~\a%}'
          [[ $TERM == xterm ]] && title=$'%{\e]2;:%~\a%}'"$title"

          PROMPT=$'\n'"%B%F{$color}[$title%~]%(!.#.\$)%f%b "
          unset color title
        fi

        HISTFILE="$HOME/.zsh_history"
        HISTSIZE=10000
        SAVEHIST=10000
        setopt HIST_IGNORE_DUPS HIST_IGNORE_SPACE
        HISTORY_IGNORE="(ls|eza|z|cd)"
      '';
    };
  };
}
