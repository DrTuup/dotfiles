return {
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      -- Ruff handles linting/formatting and ty handles type checking;
      -- disable pyright so it no longer attaches.
      -- Runs after the lang.python extra (which enables pyright), so this wins.
      opts.servers = opts.servers or {}
      opts.servers.pyright = { enabled = false }
      opts.servers.basedpyright = { enabled = false }
      -- mason = false: use the ty binary on PATH (~/.local/bin/ty), not Mason's copy
      opts.servers.ty = { enabled = true, mason = false }
    end,
  },
}
