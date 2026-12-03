# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, inputs, ... }:
let
  tsushimaTheme = pkgs.stdenv.mkDerivation {
    pname = "grub-of-tsushima-white";
    version = "1.0";

    src = inputs.grub-of-tsushima;

    installPhase = ''
      mkdir -p $out
      cp -r grub-of-tsushima-white/* $out/
    '';
  };
in
{
  imports =
    [
      ./hardware-configuration.nix
    ];

  boot.loader = {
    efi.canTouchEfiVariables = true;

    grub = {
      enable = true;
      efiSupport = true;
      device = "nodev";
      useOSProber = true;
      gfxpayloadEfi = "keep";
      theme = tsushimaTheme;
    };
  };

  boot.kernelModules = [ "uinput" ];
  services.udev.extraRules = ''
    KERNEL=="uinput", GROUP="input", MODE="0660", OPTIONS+="static_node=uinput"
  '';

  networking.hostName = "nolawz-pc"; 
  networking.networkmanager.enable = true;
  networking.networkmanager.wifi.powersave = false;

  programs.gpu-screen-recorder.enable = true;
  time.timeZone = "Asia/Kolkata";

  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
  };

  services.displayManager.sddm = {
    enable = true;
    wayland = {
      enable = true;
      compositor = "kwin";
    };
    settings = {
      Theme = {
        CursorTheme = "Bibata-Modern-Ice";
        CursorSize = 24;
      };
    };
  };


  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };


  fonts.fontconfig.enable = true;
  fonts.packages = with pkgs; [
    roboto
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
    liberation_ttf
  ];

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  environment.shells = with pkgs; [ zsh ];
  users.defaultUserShell = pkgs.zsh;
  programs.zsh.enable = true;

  virtualisation.docker = {
    enable = true;
  };

  users.users."nolawz" = {
    isNormalUser = true;
    description = "Nolawz";
    extraGroups = [ "networkmanager" "wheel" "docker" "video" "libvirtd" "input" ];
    packages = with pkgs; [];
  };

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    wireplumber.enable = true;
  };
  security.rtkit.enable = true;

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = false;
  };
  hardware.graphics.enable = true;
  hardware.graphics.enable32Bit = true;
  services.blueman.enable = true;
  services.tuned.enable = true;
  services.upower.enable = true;
  services.udisks2.enable = true;
  services.gvfs.enable = true;
  # services.tailscale.enable = true;
  services.gnome.gnome-keyring.enable = true;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    neovim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    wget
    kitty
    git
    bibata-cursors
    man
    man-db
    netcat-gnu
    qemu
    dnsmasq

    gst_all_1.gstreamer
    gst_all_1.gst-plugins-base
    gst_all_1.gst-plugins-good
    gst_all_1.gst-plugins-bad
    gst_all_1.gst-plugins-ugly

    clang
    rustc
    cargo

    pkg-config
    alsa-lib
    wayland
    libxkbcommon

    libX11
    libXcursor
    libXi
    libXrandr
    libXinerama
    libXext
    libXfixes
    libxcb
    libxkbcommon

    (retroarch.withCores (cores: with cores; [
      nestopia
    ]))

    age
    sops
    bluez
    brightnessctl
    xdg-desktop-portal-hyprland
    upower
    libnotify
    python3
    polkit
    ffmpeg
    qt6.qtbase
    qt6.qtmultimedia
    imagemagick
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
  environment.variables.PKG_CONFIG_PATH = "${pkgs.alsa-lib}/lib/pkgconfig";

  programs.nix-ld = {
  enable = true;

  libraries = with pkgs; [
    zlib
    zstd
    curl
    openssl
    libssh
    bzip2
    libxml2
    xz

    glib
    gtk3

    libX11
    libXext
    libXfixes
    libXrandr
    libXrender
    libXcursor
    libXi
    libXinerama
    libXdamage
    libXcomposite
    libXtst
    libXxf86vm
    libSM
    libICE

    libxcb
    libxkbcommon

    libGL
    libva
    libdrm
    mesa

    wayland
    egl-wayland

    SDL
    SDL2

    libusb1
    libudev0-shim

    fontconfig
    freetype
    cairo
    pango
    atk
    gdk-pixbuf

    dbus
    expat
    nspr
    nss

    stdenv.cc.cc
  ];
};

  virtualisation.libvirtd.enable = true;
  programs.virt-manager.enable = true;
  networking.firewall.trustedInterfaces = [ "virbr0" ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  services.logind.settings.Login.HandlePowerKey = "ignore";


  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "26.05"; # Did you read the comment?

}
