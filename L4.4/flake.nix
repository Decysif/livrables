{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    jailed-agents.url = "github:andersonjoseph/jailed-agents";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
      jailed-agents,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs { inherit system; };
        claude =
          jailed-agents.lib.${system}.makeJailedClaudeCode {
          };
      in
      {
        formatter = pkgs.nixfmt;
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            claude
            inotify-tools
            (texliveMedium.withPackages (
              ps: with ps; [
                todonotes
                minted
                upquote
                fontspec
              ]
            ))
          ];
        };
      }
    );
}
