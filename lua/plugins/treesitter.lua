return {
  'nvim-treesitter/nvim-treesitter',
  -- This runs the :TSUpdate command after install/update to compile parsers
  build = ':TSUpdate!', 
  -- Load Treesitter relatively early
  event = 'VeryLazy', 
  
  -- Configuration function run after the plugin loads
  config = function()
    require('nvim-treesitter.configs').setup({
      -- List of language parsers to install automatically
      ensure_installed = { 
        "c", "lua", "vim", "javascript", "html", "cpp"
      },

      -- Enable Treesitter modules
      highlight = { enable = true }, -- Crucial for advanced syntax highlighting
      indent = { enable = true },    -- Enables structure-based indentation
    })
  end,
}
