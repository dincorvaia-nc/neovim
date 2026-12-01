return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        pyright = {
          on_init = function(client)
            -- Dynamically point pyright to your project's local .venv folder
            if client.config.root_dir then
              client.config.settings.python.pythonPath = client.config.root_dir .. "/.venv/bin/python"
            end
          end,
          settings = {
            python = {
              analysis = {
                autoSearchPaths = true,
                useLibraryCodeForTypes = true,
              },
            },
          },
        },
      },
    },
  },
}
