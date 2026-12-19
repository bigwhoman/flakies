{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # --- Hyprland desktop ---
    waybar
    hyprpaper
    hyprshot
    hyprsunset
    wlogout
    rofi
    wl-clipboard
    brightnessctl
    playerctl
    mako

    # --- Terminals & CLI tools ---
    kitty
    tmux
    btop
    stow
    bat
    eza
    fzf
    ripgrep
    jq
    tree
    tldr
    killall
    lazygit
    ranger
    p7zip
    unzip
    zip
    pv
    openssl
    sshfs

    # --- System / hardware info ---
    sysstat
    lm_sensors
    gpustat
    dmidecode
    hdparm
    usbutils
    lshw
    bluetui
    ddcutil

    # --- Audio ---
    alsa-utils
    pavucontrol

    # --- C / C++ / Rust dev ---
    gcc
    gnumake
    cmake
    clang-tools
    lldb
    cpplint
    rustup
    wabt
    vscode

    # --- Python ---
    python3

    # --- Formatters (used by nvim) ---
    isort
    black
    prettierd
    stylua

    # --- Docs, papers, LaTeX ---
    texliveFull
    texlab # LaTeX LSP (nvim completion)
    zathura
    # sioyek's native Wayland backend never maps a window under Hyprland; force XWayland.
    (symlinkJoin {
      name = "sioyek";
      paths = [ sioyek ];
      nativeBuildInputs = [ makeWrapper ];
      postBuild = "wrapProgram $out/bin/sioyek --set QT_QPA_PLATFORM xcb";
    })
    (writeScriptBin "refs-zotero" (builtins.readFile ./scripts/refs-zotero))
    pandoc
    papis
    obsidian
    # zotero  # 10.0.4 fails to build on current nixpkgs; re-enable after the next flake update

    # --- Apps ---
    thunar
    brave
    telegram-desktop
    vlc
    spotify
    discord

    # --- AI CLIs ---
    claude-code
    grok-build
  ];
}
