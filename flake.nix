


{

    description = "";

    inputs = {
        nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

        home-manager = {
            url = "github:nix-community/home-manager";
            inputs.nixpkgs.follows = "nixpkgs";
        };


        auto-cpufreq = {
            url = "github:AdnanHodzic/auto-cpufreq";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        eww = {
            url = "github:elkowar/eww";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        swayfx = {
            url = "github:wlrfx/swayfx";
            inputs.nixpkgs.follows = "nixpkgs";
        };
    };

    outputs = inputs @ { nixpkgs, home-manager, ... } : {
        nixosConfigurations = {
            lisa = nixpkgs.lib.nixosSystem {
                modules = [
                    ./lisa

                    home-manager.nixosModules.home-manager {
                        home-manager.useGlobalPkgs = true;
                        home-manager.useUserPackages = true;

                        home-manager.users.maks = import ./users/maks;
                    }
                ];
            };
        };
    };

}
