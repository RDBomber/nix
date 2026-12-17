{ inputs, ... }:
{
  imports = [
    inputs.luciole.nixosModules.default
  ];

  

  environment.sessionVariables = {
    QT_QPA_PLATFORMTHEME = "gtk3";
  };

  programs.noctalia = {
    enable = true;
    systemd.enable = true;
  };

  services.displayManager.noctalia-greeter = { # Noctalia greeter
    enable = true;
    passwordlessSyncUsers = ["bomber"]; # Autosync color theme to greeter.
  };

  programs.luciole.enable = true;
  services.gvfs.enable = true;


}
