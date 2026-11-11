return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      html = {
        cmd = { "vscode-html-language-server", "--stdio" },
      },
    },
  },
}
