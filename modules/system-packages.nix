{ pkgs, inputs, ... }:

{

  programs = {
    thunar = {
      enable = true;
    };

    xfconf.enable = true;
    dconf.enable = true;

  };

  services = {
    gvfs.enable = true;
    tumbler.enable = true;
  };

  programs.amnezia-vpn.enable = true;

  imports = [inputs.multiverse.nixosModules.default];
  multiverse.enable = true;
  multiverse.pins = {
    #onlyoffice-desktopeditors = "9.7.0";
  };

  nixpkgs.overlays = [
    (final: prev: {
      transmission_4 = prev.transmission_4.overrideAttrs (old: {
        doCheck = false;
        postPatch = (old.postPatch or "") + ''
          sed -i '1i #include <QFile>' qt/DetailsDialog.cc
        '';
      });
    })
  ];

  environment.systemPackages = with pkgs; [
    wireguard-tools
    rust-analyzer
    gcc
    rustup
    lsd
    gnome-calculator
    amnezia-vpn
    vim 
    wget
    tree
    linuxPackages.xpadneo
    godu
    thunar-archive-plugin
    thunar-volman
    ncdu
    xdg-utils
    git
    alacritty
    picom
    htop
    lutris
    wireguard-tools
    wireguard-ui
    xclip
    maim
    bluez
    xscreensaver
    brave
    usbutils
    udisks
    unrar
    v4l-utils
    ffmpeg
    feh
    gobject-introspection
    (python314.withPackages (ps: with ps; [
      openpyxl
    ]))
    imagemagick
  ];

}
