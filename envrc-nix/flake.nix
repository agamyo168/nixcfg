{
  description = "Car Auctions Flake";
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs =
    {
      self,
      nixpkgs,
    }:
    let
      supportedSystems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];

      forAllSystems =
        f:
        nixpkgs.lib.genAttrs supportedSystems (
          system:
          f {
            pkgs = import nixpkgs {
              inherit system;
              config.allowUnfree = true;
            };
            inherit system;
          }
        );
    in
    {

      # 2. Development Shell
      devShells = forAllSystems (
        { pkgs, system }:
        {
          default = pkgs.mkShell {
            shellHook = ''

              echo "☁️ Environment: ${system}"
              echo "✅ Nix-native hooks initialized."
            '';

            buildInputs =
              with pkgs;

              [
                opencode
              ];

            postShellHook = ''
              echo "☁️ Environment: ${system}"
              echo "✅ Nix-native hooks initialized."
            '';
          };
        }
      );
    };
}
