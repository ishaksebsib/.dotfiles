{ pkgs, ... }:
let
  inherit (pkgs) lib;
  version = "0.3.7";
  sha256 = "3cc8f44a3ed93fbc8a0f08ff587e98bc9ffe253217f566090dad2fa5feab8f86";
in
# Spaceman's signed, notarized release (no flake in its repo). Releases are
# content-addressed by SHA-256; the current one is in
# https://anoma.ly/release/spaceman/desktop/stable.json
pkgs.stdenvNoCC.mkDerivation {
  pname = "spaceman-bin";
  inherit version;

  src = pkgs.fetchurl {
    url = "https://anoma.ly/release/spaceman/files/${sha256}/Spaceman.zip";
    sha256 = sha256;
  };

  sourceRoot = ".";
  nativeBuildInputs = [ pkgs.unzip ];
  dontBuild = true;
  # signed bundle, used as shipped
  dontFixup = true;

  installPhase = ''
    runHook preInstall
    mkdir -p $out/Applications $out/bin
    cp -R Spaceman.app $out/Applications
    ln -s $out/Applications/Spaceman.app/Contents/MacOS/spaceman $out/bin/spaceman
    runHook postInstall
  '';

  meta = {
    description = "macOS tiling window manager with stable logical windows";
    homepage = "https://github.com/anomalyco/spaceman";
    license = lib.licenses.mit;
    platforms = [ "aarch64-darwin" ];
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    mainProgram = "spaceman";
  };
}
