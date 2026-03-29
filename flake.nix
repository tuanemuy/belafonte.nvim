{
  description = "Belafonte color theme for Neovim";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        devShells.default = pkgs.mkShell {
          buildInputs = with pkgs; [
            luajit
            selene
            stylua
            neovim
            silicon
            fontconfig
            jetbrains-mono
          ];

          FONTCONFIG_FILE = pkgs.makeFontsConf {
            fontDirectories = [ pkgs.jetbrains-mono ];
          };

          shellHook = ''
            echo "Belafonte.nvim dev environment loaded"
            echo "Lua: $(lua -v 2>&1)"
            echo "Neovim: $(nvim --version | head -1)"
          '';
        };

        packages.default = pkgs.vimUtils.buildVimPlugin {
          pname = "belafonte-nvim";
          version = "0.1.0";
          src = ./.;
        };
      }
    );
}
