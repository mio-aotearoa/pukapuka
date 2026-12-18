let
  flakeLock = builtins.fromJSON (builtins.readFile ./flake.lock);
  mobileNixosLock = flakeLock.nodes.mobile-nixos.locked;
  nixpkgsLock = flakeLock.nodes.nixpkgs.locked;

  nixpkgsSrc =
    if nixpkgsLock ? url then
      builtins.fetchTarball {
        url = nixpkgsLock.url;
        sha256 = nixpkgsLock.narHash;
      }
    else
      builtins.fetchTarball {
        url = "https://github.com/${nixpkgsLock.owner}/${nixpkgsLock.repo}/archive/${nixpkgsLock.rev}.tar.gz";
        sha256 = nixpkgsLock.narHash;
      };
in
{
  pkgs ? import nixpkgsSrc { },
  mobile-nixos ? builtins.fetchTarball {
    url = "https://github.com/${mobileNixosLock.owner}/${mobileNixosLock.repo}/archive/${mobileNixosLock.rev}.tar.gz";
    sha256 = mobileNixosLock.narHash;
  },
  ...
}@args:

let
  lib = import ./lib.nix;
  patchedMobileNixos = lib.mkPatchedMobileNixos { inherit pkgs mobile-nixos; };
in
import "${patchedMobileNixos}" (
  builtins.removeAttrs args [
    "pkgs"
    "mobile-nixos"
  ]
)
