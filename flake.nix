{

  nixConfig = {
    extra-substituters = [ "https://noctalia.cachix.org" ];
    extra-trusted-public-keys = [ "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4=" ];
    trusted-users = ["root" "@wheel"];
  };


  outputs =
    { self, ... }@args:
    let inputs = (import ./.tack) { overrides = args.tackOverrides or { }; };
    in {

      nixosConfigurations.fulvita = inputs.nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = {inherit inputs; };
        modules = [
          ./modules/hosts/desktop/configuration.nix
        ];
      };


    };






}
