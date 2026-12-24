{pkgs, ...}:
{

  environment = {
      sessionVariables = {
        XMODIFIERS = "@im=fcitx";
        GTK_IM_MODULE = "fcitx";
        QT_IM_MODULES = "wayland;fcitx";
        SDL_IM_MODULE = "fcitx";
        GLFW_IM_MODULE = "fcitx";
      };
    };

  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5.addons = with pkgs; [
      fcitx5-mozc-ut
      fcitx5-gtk
      kdePackages.fcitx5-configtool
    ];
    fcitx5.waylandFrontend = true;
  };



}
