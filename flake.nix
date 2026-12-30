{
  description = "Forever Quester Unlimited, an Android game, on a PC with keyboard, mouse or gamepad";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system} = rec {
        forever-quester-unlimited = pkgs.callPackage ./package.nix { };
        default = forever-quester-unlimited;
      };

      overlays.default = final: _prev: {
        forever-quester-unlimited = final.callPackage ./package.nix { };
      };

      # programs.forever-quester-unlimited.enable = true;
      nixosModules.default = import ./nix/module.nix [ "environment" "systemPackages" ];
      homeManagerModules.default = import ./nix/module.nix [ "home" "packages" ];

      checks.${system} = {
        build = self.packages.${system}.default;
        shellcheck = pkgs.runCommand "shellcheck" { } ''
          ${pkgs.shellcheck}/bin/shellcheck ${./forever-quester-unlimited} ${./make-zip} ${./android/build.sh}
          touch $out
        '';
      };
    };
}
