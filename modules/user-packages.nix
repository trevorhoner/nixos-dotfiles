{ pkgs, ... }:
{

  gtk = {
    enable = true;

    #GTK Application theme
    theme = {
      #name = "Nightfox-Dark";
      #package = pkgs.nightfox-gtk-theme;
      name = "Sweet-Dark-v40";
      package = pkgs.sweet;
    };

    iconTheme = {
      #name = "candy-icons";
      #package = pkgs.candy-icons;
      name = "kora";
      package = pkgs.kora-icon-theme;
    };

    cursorTheme = {
      package = pkgs.nordzy-cursor-theme;
      name = "Nordzy-cursors";
      size = 24;
    };

  };

  home.packages = with pkgs; [
    libreoffice
    transmission_4-qt
    udiskie
    foliate
  	neovim
  	ripgrep
  	nil
  	nixpkgs-fmt
  	nodejs
  	gcc
    rofi
    pywal
    gimp
    fastfetch
    freecad
    pcsx2
    btop
    grim
    slurp
    qt6Packages.qt6ct
    libsForQt5.qt5ct
    papirus-icon-theme
    iwd
    thunar
    gvfs
    gtk4
    proton-vpn
    proton-vpn-cli
    wineWow64Packages.stableFull
    winetricks
    mono
    grub2
    os-prober
    unzip
    _7zz
    restic
    udisks
    steam 
    wpgtk
    gamescope
    discord
    nanosaur
    nanosaur2
  ];
}
