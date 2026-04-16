{
  description = "Schnittstelle — Desktop UI powered by QuickShell";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    quickshell = {
      url = "github:outfoxxed/quickshell";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, quickshell, ... }:
  let
    supportedSystems = [ "x86_64-linux" "aarch64-linux" ];
    forAllSystems = nixpkgs.lib.genAttrs supportedSystems;
    pkgsFor = system: nixpkgs.legacyPackages.${system};

  in {
    packages = forAllSystems (system: {
      default = (pkgsFor system).callPackage ./nix/package.nix {
        quickshell = quickshell.packages.${system}.default;
      };
    });
    nixosModules.default = { pkgs, ... }: {
      imports = [ ./nix/module.nix ];
      programs.schnittstelle.package = self.packages.${pkgs.system}.default;
    };
  };
}
