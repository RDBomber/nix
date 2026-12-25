{pkgs, ...}:
{
    services.wivrn = {
        enable = true;
        steam.enable = true;
        openFirewall= true;
        autoStart = true;
    };
}
