{ pkgs, inputs, ... }:

{
  programs.tmux = {
    enable = true;
    
    # Core options
    prefix = "C-a";
    mouse = true;
    baseIndex = 1;
    keyMode = "vi";
    escapeTime = 0;
    focusEvents = true;
    terminal = "tmux-256color";

    plugins = with pkgs.tmuxPlugins; [
      sensible
      resurrect
      yank
      {
	plugin = vim-tmux-navigator;
	extraConfig = ''
	  set -g @vim_navigator_mapping_left "M-h"
	  set -g @vim_navigator_mapping_right "M-l"
	  set -g @vim_navigator_mapping_up "M-k"
	  set -g @vim_navigator_mapping_down "M-j"
	  set -g @vim_navigator_mapping_prev "M-p"
	'';
      }
      {
	plugin = pkgs.tmuxPlugins.rose-pine.overrideAttrs (_: {
	  src = inputs.rose-pine-tmux;
	});	
	extraConfig = ''
	  # set -g @rose_pine_variant 'main'
          set -g @rose_pine_status_left_prepend_section '#(cat #{socket_path}-\#{session_id}-vimbridge)'
          set -g @rose_pine_status_right_append_section ' #(cat #{socket_path}-\#{session_id}-vimbridge-R)'
          set -g @rose_pine_window_separator ' → '
          set -g @rose_pine_directory 'on'
          set -g @rose_pine_bar_bg_disable 'on'
          set -g @rose_pine_bar_bg_transparent_option '0'
          set -g @rose_pine_left_separator ' > '
          set -g @rose_pine_right_separator ' < ';
	'';
      }
    ];

    # Custom keybindings & remaining raw tmux options
    extraConfig = ''
      # Send prefix with C-a C-a
      bind-key C-a send-prefix

      unbind r
      bind r source-file ~/.config/tmux/tmux.conf
      unbind n
      bind -n M-r source-file ~/.config/tmux/tmux.conf

      # Horizontal / vertical splits in cwd
      bind-key h split-window -v -c "#{pane_current_path}"
      bind-key v split-window -h -c "#{pane_current_path}"

      # Break current pane into its own window
      bind-key p break-pane -d

      # Pane resizing
      bind-key -r C-h resize-pane -L
      bind-key -r C-j resize-pane -D
      bind-key -r C-k resize-pane -U
      bind-key -r C-l resize-pane -R

      # Pane swapping
      bind-key -r Down swap-pane -D
      bind-key -r Up swap-pane -U

      # Copy mode & instant kill-pane
      bind-key -r V copy-mode
      bind-key x kill-pane

      # Custom prefix-based shortcuts and popups
      unbind t
      bind-key -r t neww
      bind-key -r S display-popup -E "nvim ~/scratch.md"

      bind-key -r g run-shell "tmux neww lazygit"
      bind-key -r g run-shell "tmux neww ~/.local/scripts/tmux-sessionizer"
      bind-key -r g run-shell "tmux neww ~/.local/scripts/tmux-navigator.sh"

      # Alt (Meta) keybindings
      bind -n M-d detach-client
      bind -n M-e new-window nvim
      bind -n M-f display-popup -w 50% -h 80% -E ~/.local/scripts/tmux-sessionizer
      bind -n M-g display-popup -w 80% -h 80% -E lazygit
      bind -n M-q choose-session
      bind -n M-c neww
      bind -n M-x kill-pane
      bind -n M-t display-popup -E "tmux new-session -A -s scratch-term -c /home/mrsandman"
      bind -n M-w display-popup -E ~/.local/scripts/tmux-navigator.sh
      bind -n M-v split-window -h -c "#{pane_current_path}"
      bind -n M-s split-window -v -c "#{pane_current_path}"
      bind -n 'M-N' next-layout
      bind -n 'M-P' previous-layout
      bind -n 'M-n' swap-window -dt +1
      bind -n 'M-p' swap-window -dt -1
      bind -n M-H switch-client -p
      bind -n M-J previous-window
      bind -n M-K next-window
      bind -n M-L switch-client -n
      bind -n M-S display-popup -E "tmux new-session -A -s scratch nvim /home/mrsandman/scratch.md"
      bind -n M-T split-window -v -l 15 -c "#{pane_current_path}"
      bind -n M-X kill-window;

     # Status bar & window indexing
      set -g status-interval 1
      set -g pane-base-index 1
      set-option -g renumber-windows on
      set-option -g allow-rename off
      set -g monitor-activity on
      set -g status-justify absolute-centre
      set -g status-left-length 100
      set -g status-right-length 100

      # Terminal RGB & undercurl overrides
      set -ga terminal-features ',xterm-kitty:RGB'
      set -g terminal-overrides ',*:Smulx=\E[4::%p1%dm'
      set -g terminal-overrides ',*:Setulc=\E[58::2::%p1%{65536}%/%d::%p1%{256}%/%{255}%&%d::%p1%{255}%&%d%;m'
    '';
  };
}
