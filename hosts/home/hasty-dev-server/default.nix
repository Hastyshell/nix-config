{
  hostname = "hasty-dev-server";
  homeDirectory = "/mnt/data/hastyshell";
  email = "tangsiyang2001@gmail.com";
  homeModules = [
    {
      programs.zsh.envExtra = ''
        if [ -e "$HOME/.nix-profile/etc/profile.d/nix.sh" ]; then
          . "$HOME/.nix-profile/etc/profile.d/nix.sh"
        fi
      '';
    }
  ];
}
