


{ config, pkgs, ... } : {

    # for when i'm swapping to single user setup
    # https://gist.github.com/teknolog1k/32ec30d3a7fa9617d081a8cc2d82c8cf
    home = {
        username = "maks";
        homeDirectory = "/home/maks";

        stateVersion = "26.05";
    };

    imports = [
        ./desktop
        ./programs
    ];

}
