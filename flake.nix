{
  description = "Elixir project with devshell";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = {
    self,
    nixpkgs,
    flake-utils,
  }:
    flake-utils.lib.eachDefaultSystem (
      system: let
        pkgs = import nixpkgs {inherit system;};
      in {
        devShells.default = pkgs.mkShellNoCC {
          inherit system;
          packages = with pkgs; [
            elixir
            erlang
            rebar3
            hex
            sqlite
            bruno
            sqlite-web
          ];
        };
      }
    );
}
