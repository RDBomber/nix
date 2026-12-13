{pkgs, ...}:
{

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nixpkgs.config.allowUnfree = true;

  services.libinput.enable = true; # useful for trackpads


  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };
  # remove xterm and other unneeded packages #TODO
  services.xserver.excludePackages = [ pkgs.xterm ];
}
