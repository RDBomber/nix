{pkgs, ...}:
{
  programs.steam = {
    enable = true; # Master switch, already covered in installation
    remotePlay.openFirewall = true;  # Open ports in the firewall for Steam Remote Play
    protontricks.enable = true;
  };


  environment.systemPackages = with pkgs; [
  protonplus # manage proton installations non-declaratively
  steamtinkerlaunch
  steam-run
  faugus-launcher # not necessarily steam related, used to manage games similar to bottles.
  ];
}
