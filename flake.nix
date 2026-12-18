{
  description = "Pukapuka - Mobile NixOS support patchset (Amazon Kindle Paperwhite 3 / amazon-wario)";

  inputs = {
    nixpkgs.url = "https://nixos.org/channels/nixos-unstable/nixexprs.tar.zst";
    mobile-nixos = {
      url = "github:NixOS/mobile-nixos/development";
      flake = false;
    };
    nix-systems.url = "github:nix-systems/default-linux";
  };

  outputs =
    {
      self,
      nixpkgs,
      mobile-nixos,
      nix-systems,
    }:
    let
      systems = import nix-systems;
      forAllSystems = nixpkgs.lib.genAttrs systems;

      pukapukaLib = import ./lib.nix;
      inherit (pukapukaLib) patches;

      mkPatchedMobileNixos = pkgs: pukapukaLib.mkPatchedMobileNixos { inherit pkgs mobile-nixos; };

      allDevices = [
        "amazon-wario"
      ];
    in
    {
      inherit patches;

      lib = {
        inherit mkPatchedMobileNixos allDevices;

        mkDeviceModule =
          device:
          {
            config,
            lib,
            pkgs,
            ...
          }:
          {
            imports = [
              (import "${self.lib.mkPatchedMobileNixos pkgs}/lib/configuration.nix" { inherit device; })
            ];
          };
      };

      packages = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
          patchedMobileNixos = mkPatchedMobileNixos pkgs;
        in
        {
          patched-mobile-nixos = patchedMobileNixos;
          default = patchedMobileNixos;
          winkshell = pkgs.callPackage ./pkgs/winkshell.nix { };
          plato = pkgs.callPackage ./pkgs/plato.nix { };
          oxide = pkgs.callPackage ./pkgs/oxide.nix { };
          zen-os = pkgs.callPackage ./pkgs/zen-os.nix { };
          quill-os = pkgs.callPackage ./pkgs/quill-os.nix { };
        }
      );

      nixosModules =
        builtins.listToAttrs (
          map (device: {
            name = device;
            value = self.lib.mkDeviceModule device;
          }) allDevices
        )
        // {
          default =
            {
              config,
              lib,
              pkgs,
              ...
            }:
            {
              imports = [
                (import "${self.lib.mkPatchedMobileNixos pkgs}/lib/configuration.nix" { })
              ];
            };
        };

      overlays = {
        default =
          final: super: (import "${self.lib.mkPatchedMobileNixos super}/overlay/default.nix" final super);
      };
    };
}
