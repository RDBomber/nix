{config, pkgs, ...}:
{
  imports = [
    ./core/boot.nix
    ./core/default-packages.nix
    ./core/locale.nix
    ./core/misc.nix
    ./core/tack.nix
    ./core/networking.nix
    ./core/zram.nix

    ./hardware/default.nix
    ./hardware/audio.nix
    ./hardware/ime.nix
    ./hardware/openlinkhub.nix
    ./hardware/streamdeck.nix
    ./hardware/vr.nix

    ./programs/default.nix
    ./programs/anki.nix
    ./programs/helium.nix
    ./programs/mining.nix
    ./programs/steam.nix
    ./programs/nvim.nix
    ./programs/nh.nix

    ./services/default.nix

    ./wm/env.nix
    ./wm/fonts.nix
    ./wm/hyprland.nix
    ./wm/niri.nix
    ./wm/noctalia.nix
    ./wm/xdg-portals.nix

    ./users/bomber/default.nix
  ];
}
