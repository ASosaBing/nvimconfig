return {
  -- 1. nvim-dap: The core DAP client
  {
    "mfussenegger/nvim-dap",
    
    -- Dependencies: These plugins are required for DAP functionality
    dependencies = {
      "rcarriga/nvim-dap-ui",        -- The visual interface
      "nvim-neotest/nvim-nio",        -- Async I/O requirement
      "williamboman/mason.nvim",      -- Dependency for Mason-DAP
      "jay-babu/mason-nvim-dap.nvim", -- Installs debug adapters (e.g., debugpy)
      "theHamsta/nvim-dap-virtual-text", -- Optional: Inline variable values
    },
    
    -- Config function runs after all dependencies are loaded
    config = function()
      local dap = require("dap")
      local dapui = require("dapui")
          
  -- C/C++ (CodeLLDB) Configuration
      --
      --
      --
      --
      --
      dap.adapters.codelldb = {
    type = "server",
    port = "${port}",
    executable = {
        -- **Make sure this path is correct**
        command = vim.fn.stdpath("data") .. "/mason/packages/codelldb/extension/adapter/codelldb",
        args = { "--port", "${port}" },
    },
}
        dap.configurations.cpp = {
        {
          name = "Launch file",
          type = "codelldb", -- This must match the name you configured in Step 1
          request = "launch",
          program = function()
            -- Prompts for the path to your compiled executable
              return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '\\', 'file')
          end,
          cwd = "${workspaceFolder}",
          stopOnEntry = false,
          args = {},
          -- For GDB/LLDB pretty-printing
          setupCommands = {
             {
                 text = '-enable-pretty-printing',
                 description = 'enable pretty printing',
                 ignoreFailures = false
              },
          },
      },
    -- You can add more configurations here, like 'Attach'
      }

  -- Often, C and C++ can use the same configuration
  dap.configurations.c = dap.configurations.cpp






      -- Set up DAP UI to automatically open/close on debugging events
      dap.listeners.after.event_initialized["dapui_config"] = function()
        dapui.open()
      end
      dap.listeners.before.event_terminated["dapui_config"] = function()
        dapui.close()
      end
      dap.listeners.before.event_exited["dapui_config"] = function()
        dapui.close()
      end

      -- Configure DAP Virtual Text (inline variable values)
      require("nvim-dap-virtual-text").setup({})

      -- KEYMAPS (Assumes <leader> is set to SPACE or \ )
      -- n = Normal mode, v = Visual mode (for evaluation)
      vim.keymap.set({ "n", "v" }, "<leader>db", dap.toggle_breakpoint, { desc = "DAP: Toggle Breakpoint" })
      vim.keymap.set("n", "<leader>dc", dap.continue, { desc = "DAP: Run/Continue" })
      vim.keymap.set("n", "<leader>do", dap.step_out, { desc = "DAP: Step Out" })
      vim.keymap.set("n", "<leader>di", dap.step_into, { desc = "DAP: Step Into" })
      vim.keymap.set("n", "<leader>dn", dap.step_over, { desc = "DAP: Step Over" })
      vim.keymap.set("n", "<leader>dr", dap.repl.toggle, { desc = "DAP: Toggle REPL" })
      vim.keymap.set({ "n", "v" }, "<leader>de", dapui.eval, { desc = "DAP: Evaluate (Cursor/Visual)" })
      vim.keymap.set("n", "<leader>dt", dap.terminate, { desc = "DAP: Terminate Debugger" })
      vim.keymap.set("n", "<leader>du", dapui.toggle, { desc = "DAP: Toggle UI" })
    end,
  },

  -- 2. nvim-dap-ui: Configure the visual elements
  {
    "rcarriga/nvim-dap-ui",
    -- Load only when DAP is loaded
    cmd = "DapUiToggle", 
    opts = {}, -- Empty table for default options
  },

  -- 3. mason-nvim-dap: Manages debug adapters
  {
    "jay-babu/mason-nvim-dap.nvim",
    -- This ensures Mason is set up before we try to use it to install adapters
    ft = { "c", "cpp", "python", "javascript", "typescript", "rust", "go", "java" }, 
    opts = {
      -- List the debug adapters you want Mason to automatically install here.
      ensure_installed = {
        -- "debugpy",    -- Python
        "codelldb",   -- C/C++/Rust
        -- "node2",      -- Node.js/JavaScript/TypeScript
      },
    },
    config = function(_, opts)
      require("mason-nvim-dap").setup(opts)
    end,
  },
}
