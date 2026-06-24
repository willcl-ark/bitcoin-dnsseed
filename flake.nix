{
  description = "Reusable Bitcoin DNS seed deployment NixOS module";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    dnsseedrs = {
      url = "github:willcl-ark/dnsseedrs";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { nixpkgs, dnsseedrs, ... }:
    {
      nixosModules.default = import ./nixos { inherit dnsseedrs; };

      formatter.x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.nixfmt-tree;
      formatter.aarch64-linux = nixpkgs.legacyPackages.aarch64-linux.nixfmt-tree;
    };
}
