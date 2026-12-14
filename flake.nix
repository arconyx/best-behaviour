{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      lib = nixpkgs.lib;
    in
    {
      devShells.x86_64-linux.default =
        let
          pkgs = nixpkgs.legacyPackages.x86_64-linux;
          libs = with pkgs; [
            libGL
            glfw3-minecraft
            pipewire
            flite
          ];
          java = pkgs.jdk25;
        in
        pkgs.mkShell {
          nativeBuildInputs = [ java ];

          buildInputs = libs;

          env = {
            LD_LIBRARY_PATH = lib.makeLibraryPath libs;
            JAVA_HOME = java.home;
          };
        };
    };
}
