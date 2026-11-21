{ pkgs, ... }:
let
  inherit (pkgs) lib;
  version = "0.40.17";
in
# Ollama's official macOS CLI build. nixpkgs' ollama lags (0.40.16 at the
# time) and 0.40.17 is the first release that runs Inkling 2 Mini; the
# official build also carries the MLX engine Ollama uses on Apple silicon.
# Switch back to pkgs.ollama once nixpkgs catches up.
# New releases: https://github.com/ollama/ollama/releases
pkgs.stdenvNoCC.mkDerivation {
  pname = "ollama-bin";
  inherit version;

  src = pkgs.fetchurl {
    url = "https://github.com/ollama/ollama/releases/download/v${version}/ollama-darwin.tgz";
    hash = "sha256-S52yDQd8Wh5S+0pvLmeR92rpRf0HybGlZHyC6SeCZlM=";
  };

  sourceRoot = ".";
  dontBuild = true;
  # signed binaries, used as shipped
  dontFixup = true;

  installPhase = ''
    runHook preInstall
    mkdir -p $out/lib/ollama $out/bin
    cp -R . $out/lib/ollama
    # ollama finds its engine libraries next to the real binary
    ln -s $out/lib/ollama/ollama $out/bin/ollama
    runHook postInstall
  '';

  meta = {
    description = "Get up and running with large language models locally";
    homepage = "https://ollama.com";
    changelog = "https://github.com/ollama/ollama/releases/tag/v${version}";
    license = lib.licenses.mit;
    platforms = [ "aarch64-darwin" ];
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    mainProgram = "ollama";
  };
}
