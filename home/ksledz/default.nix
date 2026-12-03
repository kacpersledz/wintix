{ pkgs, ... }:
let
  loadWorkSshKey = pkgs.writeShellScript "wintix-load-work-ssh-key" ''
    key="$HOME/.ssh/id_ed25519_work"
    [[ -f "$key" ]] || exit 0

    export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent"
    export SSH_ASKPASS="${pkgs.kdePackages.ksshaskpass}/bin/ksshaskpass"
    export SSH_ASKPASS_REQUIRE=force
    exec ${pkgs.openssh}/bin/ssh-add "$key" </dev/null
  '';
in
{
  imports = [
    ./work-apps.nix
    ./power.nix
    ../shared/brave.nix
    ../shared/development.nix
    ../shared/dolphin.nix
    ../shared/plasma.nix
    ../shared/zsh.nix
    ../shared/git-ssh.nix
  ];
  home.username = "ksledz";
  home.homeDirectory = "/home/ksledz";
  home.stateVersion = "26.05";

  programs.plasma.input.mice = [
    {
      name = "Dell Mouse MS5320W Mouse";
      vendorId = "413c";
      productId = "250a";
      acceleration = -0.70;
      accelerationProfile = "default";
    }
  ];

  xdg.configFile."autostart/wintix-load-work-ssh-key.desktop".text = ''
    [Desktop Entry]
    Type=Application
    Name=Load work SSH key
    Exec=${loadWorkSshKey}
    OnlyShowIn=KDE;
  '';

  programs.git.includes = [
    {
      condition = "gitdir:~/.wintix/";
      path = "~/.config/wintix/git-personal.inc";
    }
    {
      condition = "gitdir:~/Documents/Code/personal/";
      path = "~/.config/wintix/git-personal.inc";
    }
    {
      condition = "gitdir:~/Documents/Code/work/";
      path = "~/.config/wintix/git-work.inc";
    }
  ];
  programs.zsh.shellAliases = {
    rebuild = "wintix-rebuild";
    update = "wintix-update";
    work-bootstrap = "wintix-work-bootstrap";
  };
}
