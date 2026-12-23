{ config, pkgs, inputs, ... }:

{
  home = {
    stateVersion = "26.05";
    username = "mz";
    homeDirectory = "/home/mz";
  };

  imports = [
    inputs.noctalia.homeModules.default
    inputs.nixvim.homeModules.nixvim
    inputs.pi.homeModules.default
    ./nixvim.nix      
    ./ghostty.nix
    ./scripts.nix
    ./fetch.nix
    ./niri.nix
    ./stylix.nix
    ./starship.nix
    ./hermes.nix
  ];

  home.packages = with pkgs; [
    bat
    btop
    jq
    wget
    nixd
    ripgrep
    fd
    htop
    lua
    librewolf
    swaylock
    swayidle
    wl-clipboard 
    pavucontrol
    newsraft
    imagemagick
    win2xcur
    zenity
    python3
    python314Packages.wandb 
    ghostty
    kitty
    qbittorrent
    obsidian
    thunar
    nom
    manix
    wifitui
    yazi
    spotify
    youtube-tui
    mpvpaper
    mpv
    nixmate
    lazygit
    freetube
    tuios
    testdisk
    unzip
    feh
    xarchiver
    xfce.thunar-archive-plugin
    aichat
    nodejs_22
    
  ];

  systemd.user.services.noctalia = {
    Unit = {
      Description = "Noctalia Shell";
      After = [ "graphical-session.target" ];
    };

    Service = {
      ExecStart = "${inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default}/bin/noctalia";
      Restart = "on-failure";
    };

    Install = {
      WantedBy = [ "graphical-session.target" ];
    };
  };

#programs.starship = {
#  enable = true;
#  enableBashIntegration = true;
#  enableZshIntegration = true;
#  enableFishIntegration = true;

#   # Starship configuration settings
#      settings = {
#       add_newline = true;
#
#       format = ''
# \[$username$hostname\]\($directory\)$git_branch$git_status$rust$golang$nodejs$python$nix_shell
# $character'';
#
#       palette = "gruvbox_material";
#
#       palettes.gruvbox_material = {
#         bg_dim = "#1e2326";
#         bg0 = "#2b3339";
#         fg0 = "#d3c6aa";
#         red = "#e67e80";
#         orange = "#e69875";
#         yellow = "#dbbc7f";
#         green = "#a7c080";
#         aqua = "#83c092";
#         blue = "#7fbbb3";
#         purple = "#d699b6";
#         grey = "#859289";
#       };
#
#       # Character/Prompt Symbol
#       character = {
#         success_symbol = "[λ](bold green) ";
#         error_symbol = "[λ](bold red) ";
#         vicmd_symbol = "[V](bold orange) ";
#       };
#
#       # Directory styling
#       directory = {
#         style = "bold aqua";
#         truncation_length = 3;
#         truncation_symbol = "…/";
#         home_symbol = "   ~";
#         read_only = "   ";
#       };
#
#       # Git Configuration
#       git_branch = {
#         symbol = " ";
#         style = "bold purple";
#         format = "on [$symbol$branch]($style) ";
#       };
#
#       git_status = {
#         style = "bold red";
#         format = "([\\[$all_status$ahead_behind\\]]($style) )";
#         conflicted = "🏳";
#         ahead = "⇡\${count}";
#         behind = "⇣\${count}";
#         diverged = "⇕⇡\${count}⇣\${count}";
#         untracked = "   ";
#         stashed = "📦 ";
#         modified = "📝 ";
#         staged = "✅ ";
#         renamed = "🚚 ";
#         deleted = "🗑 ";
#       };
#
#       # Languages & Environments
#       nix_shell = {
#         symbol = "❄️ ";
#         style = "bold blue";
#         format = "via [$symbol$state]($style) ";
#       };
#
#       python = {
#         symbol = " ";
#         style = "bold yellow";
#         format = "via [$symbol$venv]($style) ";
#       };
#
#       nodejs = {
#         symbol = "   ";
#         style = "bold green";
#         format = "via [$symbol$version]($style) ";
#       };
#
#       rust = {
#         symbol = " ";
#         style = "bold orange";
#         format = "via [$symbol$version]($style) ";
#       };
#
#       # Hostname & Username (hidden by default unless over SSH)
#       username = {
#         style_user = "bold grey";
#         style_root = "bold red";
#         format = "[$user]($style)@";
#         disabled = true;
#         show_always = false;
#       };
#
#       hostname = {
#         ssh_only = true;
#         format = "[$hostname](bold orange) ";
#         disabled = false;
#       };
#     };
 # };


  programs.nixvim = {
    opts.clipboard = "unnamedplus";
  };

programs.pi.coding-agent = {
  enable = true;
#jail.enable = true;
};

programs.zsh.initContent = ''
  local-ai-connect() {
    llama-server -m ~/models/small/Qwen_Qwen3-4B-Instruct-2507-Q4_K_M.gguf \
      --alias qwen3-4b --host 127.0.0.1 --port 8080 -t 10 \
      --jinja -c 32768 -ctk q8_0 -ctv q8_0 -np 1
      }
  '';
  
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    # theme = "" so starship owns the prompt. A theme here would fight it.
    "oh-my-zsh" = {
      enable = true;
      theme = "";
      plugins = [ "git" "z" "copyfile" "copypath" ];
    };

    shellAliases = {
      ll = "ls -l";
      nixos-update = "sudo nixos-rebuild switch --flake /etc/nixos#znet";
      btw = "echo i use nixos btw";
      pyroclear = "clear";
     };

    profileExtra = ''
      if [ -z "$DISPLAY" ] && [ "$(tty)" = "/dev/tty1" ]; then
        exec niri-session
      fi
    '';
  };
  
  gtk = {
    enable = true;
 #   # No theme set — add e.g. `theme.name` / `iconTheme.name` if you want one.
  };

  qt = {
    enable = true;
    # NOTE: Kvantum is a Qt *style*, not a platform theme. Left as-is because
    # it currently works. If theming misbehaves, try:
       platformTheme.name = "qtct";
       style.name = "kvantum";
    #platformTheme.name = "kvantum";
  };
}

