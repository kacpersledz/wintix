{ config, ... }:
{
  programs.git.settings.user = {
    name = "kacpersledz";
    email = "casper.sledx@gmail.com";
  };
  programs.ssh.settings."github.com" = {
    HostName = "github.com";
    User = "git";
    IdentitiesOnly = true;
    IdentityFile = config.sops.secrets.wintix-github-ssh.path;
  };
  programs.ssh.settings."malina-test malina-test.home malina-test.local" = {
    HostName = "malina-test.home";
    User = "january";
    IdentitiesOnly = true;
    IdentityFile = "~/.ssh/malina";
  };
  programs.ssh.settings."malina malina.home" = {
    HostName = "malina.home";
    User = "january";
    IdentitiesOnly = true;
    IdentityFile = "~/.ssh/malina";
  };
  sops = {
    age.keyFile = "${config.home.homeDirectory}/.config/sops/age/keys.txt";
    defaultSopsFile = ../../secrets/github-ssh-key.yaml;
    secrets.wintix-github-ssh = { key = "github_ssh_private_key"; mode = "0400"; };
  };
  systemd.user.services.sops-nix.Unit.ConditionPathExists = "%h/.config/sops/age/keys.txt";
}
