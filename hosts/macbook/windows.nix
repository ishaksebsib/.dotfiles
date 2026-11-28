# Window look and behaviour to match Hyprland under Spaceman.
{
  system.defaults = {
    NSGlobalDomain = {
      AppleInterfaceStyle = "Dark";
      # medium sidebar text and icons (1 small, 2 medium, 3 large)
      NSTableViewDefaultSizeMode = 2;
    };

    # square window corners (rounding = 0); the same global keys OmniWM's
    # "System-wide Window Corners" writes. Apps apply it after a full relaunch.
    CustomUserPreferences.NSGlobalDomain = {
      NSConvolutionOverride1 = 0.01;
      NSConvolutionOverride2 = 0.01;
    };

    # macOS's own tiling would fight Spaceman; the Option accelerator also
    # collides with Option as the Spaceman modifier
    WindowManager = {
      EnableTilingByEdgeDrag = false;
      EnableTopTilingByEdgeDrag = false;
      EnableTilingOptionAccelerator = false;
      EnableTiledWindowMargins = false;
    };
  };
}
