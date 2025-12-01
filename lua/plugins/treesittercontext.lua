return {
  "nvim-treesitter/nvim-treesitter-context",
  
  -- The 'event' ensures the plugin loads when you open a buffer, but before
  -- you even scroll, making sure the context bar is available immediately.
  event = "VeryLazy",
  
  -- The 'opts' table passes default configuration options to the plugin.
  opts = {
    -- The maximum number of lines to display for the context.
    max_lines = 3,
    
    -- The context will follow your cursor position.
    mode = "cursor",
    
    -- Optional: Configure the separator line between the context and the code
    separator = "━",
    zindex = 20, -- Ensure it is above other floating windows
    throttle = 50, -- Debounce updates for performance
    
    -- Disable for filetypes where context is not helpful, like markdown or commit messages
    disable_current_line = true, -- Disables the context from appearing on the current line
    
    -- List filetypes to disable context for
    -- example: disable_ft = { "yaml", "markdown", "gitcommit" },
  },
  
  -- The 'config' function runs after the plugin is installed and loaded
  config = function(_, opts)
    require("treesitter-context").setup(opts)
  end,
}
