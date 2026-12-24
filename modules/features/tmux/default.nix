{ inputs, moduleWithSystem, ... }: {
  flake.nixosModules.tmux = moduleWithSystem (
    { self', ... }:
    {
      environment.systemPackages = [ self'.packages.tmux ];
    }
  );
  perSystem = { pkgs, ... }: {
    packages.tmux = inputs.wrappers.wrappers.tmux.wrap {
      inherit pkgs;
      plugins = [ pkgs.tmuxPlugins.catppuccin ];

      clock24 = false;
      modeKeys = "vi";
      prefix = "C-a";
      statusKeys = "vi";
      terminal = "tmux-256color";
      terminalOverrides = ",*:RGB";
      vimVisualKeys = true;
      configBefore = ''
        unbind C-b
        set-option -g focus-events on
        unbind %
        unbind '"'

        bind v split-window -h -c "#{pane_current_path}"
        bind s split-window -v -c "#{pane_current_path}"

        bind h select-pane -L
        bind j select-pane -D
        bind k select-pane -U
        bind l select-pane -R

        bind -n M-h select-pane -L
        bind -n M-j select-pane -D
        bind -n M-k select-pane -U
        bind -n M-l select-pane -R

        bind -n M-1 select-window -t 1
        bind -n M-2 select-window -t 2
        bind -n M-3 select-window -t 3
        bind -n M-4 select-window -t 4
        bind -n M-5 select-window -t 5
        bind -n M-6 select-window -t 6
        bind -n M-7 select-window -t 7
        bind -n M-8 select-window -t 8
        bind -n M-9 select-window -t 9

        set -g @catppuccin_flavor "mocha"
        set -g @catppuccin_window_status_style "rounded"
      '';

      configAfter = ''
        set -g status-right-length 100
        set -g status-left ""
        set -g status-right "#{E:@catppuccin_status_application}"
        set -ag status-right "#{E:@catppuccin_status_session}"
      '';
    };
  };
}
