{
  description = "NixOS and Home Manager Master Flake";


  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixvim = {
      url = "github:nix-community/nixvim/nixos-26.05";
    };

    niri = {
      url = "github:sodiboo/niri-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia = {
      url = "github:noctalia-dev/noctalia-shell";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    areofyl-fetch.url = "github:areofyl/fetch";

    stylix.url = "github:nix-community/stylix/release-26.05";

    pyroclear.url = "github:shreyanth-sureshkrishnaa/pyroclear";

    llama-cpp.url = "github:ggml-org/llama.cpp";

    hermes-agent.url = "github:NousResearch/hermes-agent";

    pi.url = "github:lukasl-dev/pi.nix";

  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      nixvim,
      niri,
      noctalia,
      stylix,
      pyroclear,
      llama-cpp,
      hermes-agent,
      pi,
      ...
    }

  @inputs:
    {
      nixosConfigurations.znet = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          ./hardware-configuration.nix
          ./configuration.nix
          ./stylix.nix

        { 
          nixpkgs.overlays = [ 
            (import ./overlays/imageio-skip-broken-tests.nix)
            llama-cpp.overlays.default
          ]; 
        }

        ({ pkgs, inputs, ... }:

        { 
          environment.systemPackages = [
            inputs.pyroclear.packages.x86_64-linux.default
            pkgs.llama-cpp
            pkgs.uv
          ];
        })

          stylix.nixosModules.stylix
          niri.nixosModules.niri
          inputs.noctalia.nixosModules.default
          home-manager.nixosModules.home-manager

          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              backupFileExtension = "backup";
              extraSpecialArgs = { inherit inputs; };
              users.mz = {
                imports = [
                  ./home.nix
                ];
              };
            };
          }
        ];
      };
    };
}
