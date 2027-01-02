{pkgs, ...}:
{

  users.users."bomber" = {
    isNormalUser = true;
    description = "Bomber";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
      git
      tetrio-desktop
      prismlauncher
      github-cli
      btop
      davinci-resolve
      kdePackages.kdenlive
    ];
  };

}
