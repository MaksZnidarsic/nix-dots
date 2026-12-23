


{ pkgs, ... } : {

    home.packages = with pkgs; [
        cbonsai
        fastfetch
        ffmpeg
        file
        jq
        libnotify
        ninja
        pandoc
        pulseaudio 
        tldr
        wayland-utils
        wlsunset
        xdg-utils
        yt-dlp
        zip unzip

        gcc cmake
        lua
        rustc cargo
        tree-sitter
        typst

        btop
        gimp
        libreoffice-qt # might add dependencies later (wiki)
        networkmanagerapplet
        qutebrowser
        stremio-linux-shell
        transmission_4-qt
        vlc
    ];

    imports = [
        ./alacritty
        ./git
        ./neovim
        ./python
        ./tex
        ./vesktop
        ./zathura

        ./applications.nix
    ];

}
