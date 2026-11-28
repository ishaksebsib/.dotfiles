# Spaceman tiling window manager, started at login by launchd.
{ perSystem, ... }:
let
  spaceman = perSystem.self.spaceman-bin;
in
{
  home.packages = [ spaceman ];

  home.file."Library/Application Support/Spaceman/config.toml".source =
    ../../../../bare/spaceman/config.toml;

  launchd.agents.spaceman = {
    enable = true;
    config = {
      ProgramArguments = [ "${spaceman}/Applications/Spaceman.app/Contents/MacOS/spaceman-agent" ];
      RunAtLoad = true;
      KeepAlive.SuccessfulExit = false;
      ProcessType = "Interactive";
      # updates come from bumping packages/spaceman-bin
      EnvironmentVariables.SPACEMAN_DISABLE_UPDATES = "1";
    };
  };
}
