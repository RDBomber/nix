{ inputs, pkgs, ... }:
{
  imports = [
    inputs.luciole.nixosModules.default
  ];


  programs.noctalia = {
    enable = true;
    systemd.enable = true;
  };

  services.displayManager.noctalia-greeter = { # Noctalia greeter
    enable = true;
    passwordlessSyncUsers = ["bomber"]; # Autosync color theme to greeter.
    settings = {
      cursor = {
        theme = "Bibata-Modern-Classic";
        size = 24;
        path = pkgs.bibata-cursors;
      };

    };

  };

  programs.luciole.enable = true;
  services.gvfs.enable = true;


}
