{inputs, pkgs, ...}:
{
    environment.systemPackages = [ # wanted to test a GSM alternative because the appimage doesn't work out of the box
        inputs.kimochi.packages.${pkgs.stdenv.hostPlatform.system}.kimochi
    ];
}
