{
  description = "C + GCC + SDL3 development environment for NixOS";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};

      sdlRuntimeLibraryPath = pkgs.lib.makeLibraryPath [
        pkgs.sdl3
        pkgs.wayland
        pkgs.libxkbcommon
        pkgs.vulkan-loader
        pkgs.libglvnd
      ];
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        packages = [
          pkgs.gcc
        ];

        buildInputs = [
          pkgs.sdl3
        ];

        shellHook = ''
          export LD_LIBRARY_PATH="${sdlRuntimeLibraryPath}:/run/opengl-driver/lib''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"

          echo "gcc $(gcc -dumpfullversion)"
          echo "SDL3 development environment ready"
        '';
      };
    };
}
