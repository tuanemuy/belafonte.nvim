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
        jetbrains-mono-static = pkgs.runCommand "jetbrains-mono-static" {} ''
          mkdir -p $out/share/fonts/truetype
          cp ${pkgs.jetbrains-mono}/share/fonts/truetype/JetBrainsMono-Regular.ttf $out/share/fonts/truetype/
          cp ${pkgs.jetbrains-mono}/share/fonts/truetype/JetBrainsMono-Bold.ttf $out/share/fonts/truetype/
          cp ${pkgs.jetbrains-mono}/share/fonts/truetype/JetBrainsMono-Italic.ttf $out/share/fonts/truetype/
          cp ${pkgs.jetbrains-mono}/share/fonts/truetype/JetBrainsMono-BoldItalic.ttf $out/share/fonts/truetype/
        '';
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
            fontDirectories = [ jetbrains-mono-static ];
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
