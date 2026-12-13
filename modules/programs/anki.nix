{pkgs, ...}:

let
  anki-rwkv = pkgs.callPackage ../../pkgs/anki-rwkv.nix {};
in
{
  environment.systemPackages = with pkgs; [
    anki-rwkv
  ];
}
