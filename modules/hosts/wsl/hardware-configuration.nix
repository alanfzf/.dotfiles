{
  flake.nixosModules.wsl-hardware =
    { lib, ... }:
  {
      nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
      system.stateVersion = "25.05";
    };
}
