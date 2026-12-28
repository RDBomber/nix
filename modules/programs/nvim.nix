{inputs, ...}:
{
  imports = [
    inputs.nvf.nixosModules.default
  ];

  programs.nvf = {
    enable = true;
    settings = {

      vim = {
        viAlias = true;
        vimAlias = true;
        options.tabstop = 2;

        lsp.servers.marksman.enable = true;

        languages = {
          bash.enable = true;
          nix.enable = true;
        };

        luaConfigPost = "vim.cmd('set notermguicolors')"; # just to use terminal colors, prob not the right way but it's whatever


      };



    };
  };
}
