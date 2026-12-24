{
  description = "Home Manager configuration of hxia";

  inputs = {
    # Specify the source of Home Manager and Nixpkgs.
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    emacs-tramp-rpc.url = "github:ArthurHeymans/emacs-tramp-rpc";
    # nixGL as flake input
    nixgl.url = "github:nix-community/nixGL";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      emacs-tramp-rpc,
      nixgl,
      nixpkgs,
      home-manager,
      ...
    }:
    let
      mkHome =
        {
          headless ? false,
          enableZsh ? false,
          system ? "x86_64-linux",
        }:
        let
          pkgs = import nixpkgs {
            inherit system;
            config.allowUnfree = true;
            overlays = [
              nixgl.overlay
              emacs-tramp-rpc.overlays.default
            ];
          };
        in
        home-manager.lib.homeManagerConfiguration {
          inherit pkgs;
          modules = [ ./home.nix ] ++ nixpkgs.lib.optional enableZsh ./zsh.nix;
          extraSpecialArgs = {
            inherit nixgl headless;
          };
        };
    in
    {
      homeConfigurations = {
        hxia = mkHome { headless = true; };

        "hxia@starlite5" = mkHome { headless = false; };

        "hxia@gpdwinmax2" = mkHome { headless = false; };

        # WSL is the only host where Home Manager should install and configure Zsh.
        "hxia@hxia-lenovo-legion" = mkHome {
          headless = true;
          enableZsh = true;
        };

        hxia-headless = mkHome {
          headless = true;
        };

        # OrangePi 5 (aarch64). A bare `home-manager switch --flake .` picks
        # this up by hostname here, so it never falls through to the x86_64 one.
        "hxia@orangepi5" = mkHome {
          system = "aarch64-linux";
          headless = true;
        };
      };
    };
}
