{ config, pkgs, lib, inputs, ... }:

{
  imports = [
    ./hyprland.nix
    ./zsh.nix
    ./kitty.nix
    ./theming.nix
    ./spotify.nix
    ./mpv.nix
  ];

  home.username = "nolawz";
  home.homeDirectory = "/home/nolawz";
  home.stateVersion = "26.05";

  sops = {
    defaultSopsFile = ./secrets/secrets.yaml;
    age.keyFile = "/home/nolawz/.config/sops/age/keys.txt";
    secrets.lastfm-password = {};
  };

  home.packages = with pkgs; [
    hypridle
    p7zip
    aria2
    unzip
    qbittorrent
    mpc
    mpd
    yt-dlp
    mpd
    rmpc
    vimiv-qt
    rofi
    matugen
    auto-cpufreq
    nbfc-linux
    ripgrep
    nemo-with-extensions
    nwg-displays
    starship
    btop
    bat
    eza
    playerctl
    grim
    slurp
    uv
    wl-clipboard
    cliphist
    hyprpicker
    pavucontrol
    obsidian
    sioyek
    mangal
    android-tools
    caido-desktop
    caido-cli
    ghidra
    tor-browser
    keepassxc
    jq
    nasm
    texliveFull
    pdf2svg
    libreoffice
    telegram-desktop
    inkscape
    nh
    # genymotion
    virtualbox
    ani-cli
    font-smc-rachana
    font-smc-raghumalayalamsans
    calibre

    nerd-fonts.caskaydia-cove
    nerd-fonts.jetbrains-mono

    file
    zsteg
    steghide
    exiftool
    hexedit
    xxd
    foremost
    stegsolve
    nmap
    iverilog
    gtkwave

    wineWow64Packages.stagingFull
    winetricks

    openssl
    gdb
    opencode
    github-copilot-cli
    gradle
    jdk
    nodejs
    prisma
    bun
    gcc
    gnumake
    jdt-language-server
    libcap
    go
    typst
    tree-sitter
    pwntools
    # pwninit
    patchelf
    (python3.withPackages (python-pkgs: with python-pkgs; [
      evdev
      ropper
      requests
      numpy
      guessit
    ]))
  ];

  programs.git = {
    enable = true;
    lfs.enable = true;
    settings.user.name = "aman333nolawz";
    settings.user.email = "amananudhiu@gmail.com";
    settings = {
      init.defaultBranch = "main";
    };
  };
  programs.gh = {
    enable = true;
    gitCredentialHelper = {
      enable = true;
    };
  };


  services.mpd = {
    enable = true;
    musicDirectory = "/home/nolawz/Music";
    extraConfig = ''
    audio_output {
      type "pipewire"
      name "PipeWire"
      mixer_type "software"
    }
  '';
  };

  services.mpdscribble = {
    enable = true;

    endpoints = {
      "last.fm" = {
        username = "Nolawz_333";
        passwordFile = config.sops.secrets.lastfm-password.path;
      };
    };
  };

  services.mpris-proxy.enable = true;
  services.udiskie = {
    enable = true;
    settings = {
        # workaround for
        # https://github.com/nix-community/home-manager/issues/632
        program_options = {
            # replace with your favorite file manager
            file_manager = "${pkgs.nemo-with-extensions}/bin/nemo";
        };
    };
  };


  programs.nyaa.enable = true;
  programs.sioyek = {
    enable = true;
    config = {
      background_color = "1.0 1.0 1.0";
      startup_commands = [
        "toggle_visual_scroll"
        "toggle_statusbar"
      ];
      text_highlight_color = "1.0 0.0 0.0";
    };
  };

  xdg.configFile = {
    "noctalia".source = ./config/noctalia;
    "zsh".source = ./config/zsh;
    "nvim".source = ./config/nvim;
    "mpv/fonts".source = ./config/mpv/fonts;
    "mpv/input.conf".source = ./config/mpv/input.conf;
    "mpv/script-opts/rate_movie.py".source = ./config/mpv/script-opts/rate_movie.py;
    "mpv/script-opts/anitracker.py".source = ./config/mpv/script-opts/anitracker.py;
    "mpv/script-opts/trakt.py".source = ./config/mpv/script-opts/trakt.py;
    "mpv/script-opts/trakt.conf".source = ./config/mpv/script-opts/trakt.conf;
    "mpv/script-opts/streamsave.conf".source = ./config/mpv/script-opts/streamsave.conf;
    "mpv/scripts".source = ./config/mpv/scripts;
    "nyaa".source = ./config/nyaa;
    "pwntools".source = ./config/pwntools;
    "electron-flags.conf".source = ./config/electron-flags.conf;
    "hypr/keybinds.lua".source = ./config/hypr/keybinds.lua;
    "hypr/windowrules.lua".source = ./config/hypr/windowrules.lua;
    "hypr/hypridle.conf".source = ./config/hypr/hypridle.conf;
    "spotify-flags.conf".text = ''
      --enable-features=UseOzonePlatform
      --ozone-platform=wayland
      --enable-wayland-ime
    '';
  };

  home.file = {
    ".local/share/streams.txt".source = ./share/streams.txt;
    ".local/bin/" = {
      source = ./bin;
      recursive = true;
      executable = true;
    };
    ".gdbinit".text = ''
      source /home/nolawz/pwndbg/gdbinit.py
    '';
  };

  home.sessionVariables = {
    NIXOS_OZONE_WL = "1";
    EDITOR = "nvim";
    TERMINAL = "kitty";
    EXPLORER = "nemo";

    GTK_THEME = "adw-gtk3-dark";
    GTK_APPLICATION_PREFER_DARK_THEME = "1";
    QT_STYLE_OVERRIDE = "gtk3";
    QT_QPA_PLATFORMTHEME = "gtk3";

    LC_ALL = "en_US.UTF-8";
    LANG = "en_US.UTF-8";
    LANGUAGE = "en_US.UTF-8";

    PWNDBG_NO_AUTOUPDATE = 1;
  };

  home.sessionPath = [
    "$HOME/.local/bin"
    "$HOME/.cargo/bin"
  ];


  programs.home-manager.enable = true;
}
