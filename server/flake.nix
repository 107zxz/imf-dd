{
  inputs = {
    utils.url = "github:numtide/flake-utils";
  };
  outputs =
    {
      self,
      nixpkgs,
      utils,
    }:
    utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        devShell = pkgs.mkShell {
          buildInputs = with pkgs; [
              libGLX
              clojure
              clojure-lsp
              neil
              jre_minimal
              babashka
          ];

          shellHook = ''
          export LD_LIBRARY_PATH="${pkgs.lib.makeLibraryPath [
            pkgs.libGLX
            pkgs.glib
            pkgs.libXxf86vm
            pkgs.libXtst
          ]}:$LD_LIBRARY_PATH"
          '';
        };
      }
    );
}
