#TODO
{pkgs, ...}:
{
  programs.niri.enable = true;

  environment.systemPackages = with pkgs; [
    xwayland-satellite # xwayland support
  ];

  security.polkit.enable = true;
}
