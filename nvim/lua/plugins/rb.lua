return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        ruby_ls = {
          autostart = true,
          on_attach = function(client, bufnr)
            -- client.server_capabilities.documentFormattingProvider = true -- This is actually not required for me, but try to add it
            client.server_capabilities.semanticTokensProvider = false -- Avoids incorrect highlightning for classes
          end,
        },
      },
    },
  },
}
