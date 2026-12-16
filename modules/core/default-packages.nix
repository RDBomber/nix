{config, pkgs, ...}:
{
  environment.systemPackages = with pkgs; [

    vim
    wget
    ripgrep
    eza
    fd
    nixd
    psmisc
    tealdeer
    xdg-utils
    tree
    superfile

    zip
    unzip
    ffmpeg-full
    p7zip

    mangohud
    smartmontools
    fastfetch
    usbutils
    udisks
    xdg-user-dirs

    ghostty
    gnome-disk-utility
    loupe
    celluloid
    evince
    usbimager
    gnome-calculator
    drawing
    papirus-icon-theme
    nwg-look
    adw-gtk3
    mpv

    #TODO - move packages to user packages or declarative format if possible
    zed-editor
    gearlever
    vesktop
  ];
}
