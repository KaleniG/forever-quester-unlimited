# The same module for NixOS and Home Manager; they only differ in where packages go.
packagesPath:
{ config, lib, pkgs, ... }:

let
  cfg = config.programs.forever-quester-unlimited;
in
{
  options.programs.forever-quester-unlimited = {
    enable = lib.mkEnableOption "Forever Quester Unlimited, an Android game, in a small Android machine. The game itself is installed afterwards, with `forever-quester-unlimited install`";

    gameFolder = lib.mkOption {
      type = lib.types.nullOr lib.types.str;
      default = null;
      example = "$HOME/Games/ForeverQuesterUnlimited";
      description = "The folder the game and its progress are kept in. null means ~/.local/share/forever-quester-unlimited.";
    };

    package = lib.mkOption {
      type = lib.types.package;
      default = pkgs.callPackage ../package.nix { inherit (cfg) gameFolder; };
      defaultText = lib.literalExpression "pkgs.callPackage ./package.nix { inherit (config.programs.forever-quester-unlimited) gameFolder; }";
      description = "The package with the launcher, the app menu entry and the icon.";
    };
  };

  config = lib.mkIf cfg.enable (lib.setAttrByPath packagesPath [ cfg.package ]);
}
