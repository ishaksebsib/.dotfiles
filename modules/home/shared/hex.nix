# Hex local voice dictation. Linux uses the flake's Home Manager module (built
# from source); macOS uses the official app (packages/hex-bin).
# Shortcut and other settings: programs.hex.shortcut / programs.hex.settings
# on Linux; keys are the names `hex settings list` prints.
{
  inputs,
  perSystem,
  pkgs,
  lib,
  ...
}:
let
  inherit (pkgs.stdenv.hostPlatform) isDarwin isLinux;
in
{
  imports = [ inputs.hex.homeManagerModules.hex ];

  config = lib.mkMerge [
    (lib.mkIf isLinux {
      # started from Hyprland (bare/hypr/hyprland.conf), which brings up no
      # graphical-session.target for autostart to hang off
      programs.hex.enable = true;
    })

    (lib.mkIf isDarwin {
      home.packages = [ perSystem.self.hex-bin ];
      # updates come from bumping packages/hex-bin, not the in-app updater
      targets.darwin.defaults."anomaly.hex".DisableUpdates = true;
    })
  ];
}
