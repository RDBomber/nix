{inputs, ...}:
{
  imports = [
    inputs.nvf.nixosModules.default
  ];

  programs.nvf = {
    enable = true;
    settings = {
      vim.viAlias = false;
      vim.vimAlias = true;
      vim.options.tabstop = 4; 

      vim.lsp = {
        enable = true;
      };


    };
  };
}
