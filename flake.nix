{
  description = "Linux supervisor for an already enrolled Codex executor";
  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  outputs = { self, nixpkgs }: let
    each = nixpkgs.lib.genAttrs [ "x86_64-linux" "aarch64-linux" ];
  in {
    homeManagerModules.default = ./home-manager.nix;
    packages = each (system: rec {
      dot-executor = nixpkgs.legacyPackages.${system}.callPackage ./package.nix {};
      default = dot-executor;
    });
    checks = each (system: { inherit (self.packages.${system}) dot-executor; });
  };
}
