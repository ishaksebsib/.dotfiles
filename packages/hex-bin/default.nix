{ pkgs, ... }:
let
  inherit (pkgs) lib;
  version = "3.5.2";
in
# Hex's official macOS app; its flake (the `hex` input) builds Linux only.
# Keep the version in step with the `hex` flake input.
# New releases: https://github.com/anomalyco/hex/releases
pkgs.stdenvNoCC.mkDerivation {
  pname = "hex-bin";
  inherit version;

  src = pkgs.fetchurl {
    url = "https://github.com/anomalyco/hex/releases/download/v${version}/hex-${version}-macos-arm64.dmg";
    hash = "sha256-droYoowNmsfeFPk3ggXMMNlpcyudXBAXTGqfLo2a0lA=";
  };

  sourceRoot = ".";
  nativeBuildInputs = [ pkgs._7zz ];
  # -snld keeps the bundle's symlinks, which its signature covers
  unpackCmd = ''7zz x -snld "$curSrc"'';
  dontBuild = true;
  # signed bundle, used as shipped
  dontFixup = true;

  installPhase = ''
    runHook preInstall
    mkdir -p $out/Applications $out/bin
    cp -R Hex.app $out/Applications
    # the hex CLI lives inside the app
    ln -s $out/Applications/Hex.app/Contents/MacOS/hex $out/bin/hex
    runHook postInstall
  '';

  meta = {
    description = "Local voice dictation";
    homepage = "https://github.com/anomalyco/hex";
    changelog = "https://github.com/anomalyco/hex/releases/tag/v${version}";
    license = lib.licenses.mit;
    platforms = [ "aarch64-darwin" ];
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    mainProgram = "hex";
  };
}
