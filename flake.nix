


{

    description = "";

    # for when i decide to clean this
    # https://nixos-and-flakes.thiscute.world/nixos-with-flakes/nixos-flake-and-module-system#install-system-packages-from-other-flakes
    inputs = {
        nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

        home-manager = {
            url = "github:nix-community/home-manager";
            inputs.nixpkgs.follows = "nixpkgs";
        };
    };

    outputs = inputs @ { nixpkgs, home-manager, ... } : {
        nixosConfigurations = {
            lisa = nixpkgs.lib.nixosSystem {
                # specialArgs = { inherit inputs; };
                modules = [
                    ./lisa

                    home-manager.nixosModules.home-manager {
                        home-manager.useGlobalPkgs = true;
                        home-manager.useUserPackages = true;
                        home-manager.extraSpecialArgs = { inherit inputs; };

                        home-manager.users.maks = import ./users/maks;
                    }

                    { _module.args = { inherit inputs; }; }
                ];
            };
        };
    };

}
