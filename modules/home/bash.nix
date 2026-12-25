{ pkgs, ... }:

{
  # Env vars
  home.sessionVariables = {
    BROWSER = "firefox";
    BASHRC = "$HOME/.bashrc";
    EDITOR = "nvim";
    ALTED = "vim";
    VISUAL = "nvim";
    VIMRC = "$HOME/.vimrc";
    NVIMRC = "$HOME/.config/nvim";
    OBSIDIAN_VAULT = "$HOME/Documents/Obsidian Vaults/Dashboard/Current TO-DO.md";
    MANPAGER = "nvim +Man!";
    LESS = "$LESS -R";
    BATPIPE = "color";
    # TODO: Finish this installation
    # SDKMAN_DIR = "$HOME/.sdkman";
  };

  home.sessionPath = [
    "$HOME/go/bin"
    "$HOME/.local/scripts"
  ];

  programs.fzf = {
    enable = true;
    enableBashIntegration = true;
    defaultCommand = ''rg --files --hidden -g "!.git"'';
    defaultOptions = [
      "-m"
      "--height 40%"
      "--border"
    ];
  };

  programs.bat = {
    enable = true;
    extraPackages = with pkgs.bat-extras; [ batpipe ];
  };

  programs.readline = {
    enable = true;
    variables = {
      editing-mode = "vi";
    };
  };

  programs.bash = {
    enable = true;
    enableCompletion = true;

    historyControl = [
      "ignoreboth"
      "erasedups"
    ];
    historySize = 20000;
    historyFileSize = 40000;

    shellOptions = [
      "histappend"
      "checkwinsize"
      "autocd"
      "dotglob"
    ];

    ## ALIASES
    shellAliases = {
      # LS & GREP
      l = "ls -CF";
      ls = "ls --color=auto";
      ll = "ls -lahF";
      la = "ls -A";
      dir = "dir --color=auto";
      grep = "grep --color=auto";
      fgrep = "fgrep --color=auto";
      egrep = "egrep --color=auto";

      # File management
      infuse = "chmod u+x";
      tree-size = "tree -s -h --du";
      trunk = "tree -a -C";

      # Useful (and not so useful) shortcuts
      bt = "btop";
      ct = "bat --number";
      flakeupdate = "nix flake update ~/Gitchub/nixos-config";
      fsh = "flameshot >/dev/null 2>&1 &! disown";
      lol = "toilet --gay lol";
      matrix = "cmatrix -a -C red";
      nrl = "sudo nixos-rebuild switch --flake ~/Gitchub/nixos-config#mixed-endian";
      nyan = "nyancat -n";
      onefetch = "onefetch --include-hidden";
      srp = "ssh ssh.mrs4ndman.dev";
      slay = "toilet --gay";
      spotdl-playlist-flac = "spotdl --audio youtube-music --bitrate auto --threads 8 --preload --m3u playlist-name --print-errors --scan-for-songs --format flac --overwrite metadata";
      svi = "sudoedit";
      tattach = "tmux attach-session -t";
      temps = "psensor 2>&1";

      # Config shortcuts
      bup = "source ~/.bashrc && echo 'Sourced .bashrc OK - .bashrc recargado OK'";
      dwn = "cd ~/Downloads";
      dtop = "cd ~/Desktop";
      gch = "cd ~/Gitchub";
      nvrc = "nvim .config/nvim/";

      # In-shell program shortcuts
      bonk = "exit";
      boop = "sudo systemctl restart";
      "cat!" = "sudo cat";
      cl = "clear";
      cls = "clear";
      meminfo = "free -html";
      ":q" = "exit";
      servlist = "sudo service --status-all";
      sstate = "sudo systemctl status";
      sreload = "sudo systemctl reload";
      sstop = "sudo systemctl stop";
      syncerr = "find -name '*.sync-*'";
      vls = "watch -n 0.1 ls -la";
      wut = "whatis";

      # Multi-program / utility aliases
      af = "alias | fzf";
      fv = ''file=$(fd --hidden | fzf); if [ -n "$file" ]; then nvim "$file"; fi'';
      fenv = "printenv | fzf";
      did = "history | grep";
      font-search = "fc-list | fzf";
      gensecpass = ''head -c 32 /dev/random | base64 | sed "s:[+=/]::g" | head -c 32'';
      myip = "curl ipinfo.io/ip";
      missile = "sudo find / -name 2>/dev/null";
      ports = "sudo lsof -l -P -n | grep LISTEN";
      speedy = "sudo mount -t tmpfs -o size=1024M tmpfs /media/rammy";
      sysinfo = "sudo fdisk -l; blkid; lshw; lscpu; lspci; df -hl -x squashfs";

      # Git aliases
      yeet = "git push";
      YEET = "git push --force";
      yoink = "git pull";
      lg = "lazygit";
      gaa = "git add .";
      gc = "git commit";
      gca = "git commit --amend";
      gce = "git commit --allow-empty";
      gcm = "git commit -am";
      gcn = "git commit --amend --no-edit";
      gcl = "git clean";
      gco = "git checkout";
      gcp = "git checkout -";
      gd = "git diff";
      gds = "git diff --staged";
      grg = "git remote get-url origin";
      gib = "git init -b";
      gin = "git init";
      gl = "git log --oneline --graph --all";
      glp = "git log --graph --oneline --decorate";
      glu = ''git log --graph --oneline --pretty="%h %an %ar - %s"'';
      gpo = "git push origin";
      grv = "git revert";
      grc = "git rm --cached";
      gs = "git status -s";
      gst = "git status";
      gsh = "git stash";
      gsa = "git stash apply";
      gsl = "git stash list";
      gsp = "git stash pop";

      # Tmux aliases
      tbg-switch = "tmux new-session -ds tmux-bg && tmux switch-client -t tmux-bg";
      tls = "tmux ls";
      tks = "tmux kill-session -t";
      trs = "tmux rename-session";
      twin = "$HOME/.local/scripts/tmux-windowizer";

      # Neovim aliases
      v = "nvim";
      nv = "nvim";
      nvdiff = "nvim -d";
      oil = ''nvim "+Oil"'';
    };

    initExtra = ''
      # Dircolors & lesspipe
      if [ -x "$(command -v dircolors)" ]; then
        test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
      fi
      [ -x "$(command -v lesspipe)" ] && eval "$(SHELL=/bin/sh lesspipe)"

      # Optional external bash_aliases
      if [ -f ~/.bash_aliases ]; then
        . ~/.bash_aliases
      fi

      # Archive extractor
      ex () {
        if [ -f "$1" ] ; then
          case $1 in
            *.tar.bz2)  tar xjf "$1"   ;;
            *.tar.gz)   tar xzf "$1"   ;;
            *.bz2)      bunzip2 "$1"   ;;
            *.rar)      unrar x "$1"   ;;
            *.gz)       gunzip "$1"    ;;
            *.tar)      tar xf "$1"    ;;
            *.tbz2)     tar xjf "$1"   ;;
            *.tgz)      tar xzf "$1"   ;;
            *.zip)      unzip "$1"     ;;
            *.Z)        uncompress "$1";;
            *.7z)       7za e x "$1"   ;;
            *.deb)      ar x "$1"      ;;
            *.tar.xz)   tar xf "$1"    ;;
            *.tar.zst)  unzstd "$1"    ;;
            *)          echo "'$1' could not be extracted with ex() - No se ha podido extraer con ex" ;;
          esac
        else
          echo "'$1' is not a valid file - '$1' no es un tipo de archivo válido"
        fi
      }

      # Create then change dir
      function mkcd() {
        mkdir -p "$1" && cd "$1" || return
      }

      function tns () { 
        tmux new-session -ds "$1" && tmux switch-client -t "$1"
      }

      # batpipe integration (uses Nix path dynamically)
      if command -v batpipe >/dev/null 2>&1; then
        eval "$(batpipe)"
        unset LESSCLOSE
      fi

      # Custom bash start banner
      if [ "$USER" = "mrsandman" ] && [ -f "$HOME/.bash-start" ]; then
        lolcat < "$HOME/.bash-start"
      fi

      # SDKMAN (must remain at the end)
      # [[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"
    '';
  };
}
