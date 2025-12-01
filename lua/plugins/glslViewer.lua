-- File: lua/plugins/glsl.lua
return {
  {
    "timtro/glslView-nvim",
    lazy = true,
    ft = "glsl", -- Lazy load only on GLSL files
    cmd = { "GlslView" }, -- Load when the command is run
    config = function()
      -- Optional config: strictly mapped to the plugin's functionality
      -- The plugin mainly uses the :GlslView command.
      -- You can add a specific keybinding here if you like:
      -- vim.keymap.set("n", "<leader>gv", "<cmd>GlslView<CR>", { desc = "Open glslViewer" })
    end,
  },
  -- Optional: Add GLSL LSP support for autocomplete/diagnostics
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      opts.servers = opts.servers or {}
      opts.servers.glsl_analyzer = {} -- Requires 'glsl_analyzer' binary installed
      return opts
    end,
  },
}
