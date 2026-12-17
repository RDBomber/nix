{inputs, pkgs, ...}:
{
    environment.systemPackages = [
        inputs.kimochi.packages.$pkgs.stdenv.hostPlatform.system.kimochi
    ];
}
