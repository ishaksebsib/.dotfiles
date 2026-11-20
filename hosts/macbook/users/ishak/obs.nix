# OBS video and recording settings for the MacBook's built-in screen.
# OBS rewrites its profile on exit, so the file stays OBS's own: activation
# only sets these keys in it (quit OBS before a rebuild, or it saves its
# old values over them).
{ lib, pkgs, ... }:
let
  profile = "Library/Application Support/obs-studio/basic/profiles/Untitled/basic.ini";

  settings = {
    # canvas and output at the panel's native 3456x2234, so the screen
    # capture fills it 1:1 with no scaling
    Video = {
      BaseCX = 3456;
      BaseCY = 2234;
      OutputCX = 3456;
      OutputCY = 2234;
      FPSType = 0;
      FPSCommon = 60;
    };
    # HEVC on the hardware encoder, "Indistinguishable Quality" preset
    SimpleOutput = {
      RecEncoder = "apple_hevc";
      RecQuality = "HQ";
    };
  };

  setKeys = lib.concatLines (
    lib.flatten (
      lib.mapAttrsToList (
        section:
        lib.mapAttrsToList (
          key: value:
          ''run ${lib.getExe pkgs.crudini} --ini-options=nospace --set "$ini" ${section} ${key} ${toString value}''
        )
      ) settings
    )
  );
in
{
  home.activation.obsSettings = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    ini="$HOME/${profile}"
    if [ ! -e "$ini" ]; then
      run mkdir -p "$(dirname "$ini")"
      run ${lib.getExe pkgs.crudini} --ini-options=nospace --set "$ini" General Name Untitled
    fi
    ${setKeys}
  '';
}
