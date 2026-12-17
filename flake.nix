{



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
