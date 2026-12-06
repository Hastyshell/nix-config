{ pkgs, ... }:
let
  profileData = builtins.fromJSON (builtins.readFile ./nix-default.json);
  defaultProfileGuid = (builtins.head profileData.Profiles).Guid;
in
{
  home.packages = with pkgs; [
    iterm2
  ];

  # Use a Dynamic Profile so Nix manages the default profile without overwriting user-created profiles.
  home.file."Library/Application Support/iTerm2/DynamicProfiles/nix-default.json".source =
    ./nix-default.json;

  targets.darwin.defaults."com.googlecode.iterm2" = {
    "Default Bookmark Guid" = defaultProfileGuid;
    AllowClipboardAccess = true;
    SoundForEsc = false;
    VisualIndicatorForEsc = false;
    HapticFeedbackForEsc = false;
  };
}
