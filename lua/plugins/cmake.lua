return {
  {
    "Civitasv/cmake-tools.nvim",
    ft = { "c", "cpp", "cmake" }, -- Lazy load on C/C++ or CMake files
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    -- Add keybindings here
    keys = {
      { "<leader>cg", "<cmd>CMakeGenerate<CR>", desc = "CMake Generate" },
      { "<leader>cb", "<cmd>CMakeBuild<CR>", desc = "CMake Build" },
      { "<leader>cr", "<cmd>CMakeRun<CR>", desc = "CMake Run" },
      { "<leader>cd", "<cmd>CMakeDebug<CR>", desc = "CMake Debug" },
      { "<leader>cs", "<cmd>CMakeSelectBuildType<CR>", desc = "CMake Select Build Type" },
      { "<leader>ct", "<cmd>CMakeSelectBuildTarget<CR>", desc = "CMake Select Build Target" },
      { "<leader>cl", "<cmd>CMakeSelectLaunchTarget<CR>", desc = "CMake Select Launch Target" },
      { "<leader>co", "<cmd>CMakeOpenExecutor<CR>", desc = "CMake Open Executor" },
      { "<leader>cc", "<cmd>CMakeCloseExecutor<CR>", desc = "CMake Close Executor" },
      { "<leader>ci", "<cmd>CMakeInstall<CR>", desc = "CMake Install" },
      { "<leader>cq", "<cmd>CMakeStop<CR>", desc = "CMake Stop" },
    },
    config = function()
      require("cmake-tools").setup {
        cmake_command = "cmake",
        ctest_command = "ctest",
        cmake_regenerate_on_save = true, -- Auto-generate when CMakeLists.txt is saved
        cmake_generate_options = { "-DCMAKE_EXPORT_COMPILE_COMMANDS=1" },
        cmake_build_directory = "build", -- Default build directory
        cmake_build_directory_prefix = "cmake-build-", -- Prefix for build directory if using presets

        cmake_runner = {
          name = "terminal", -- 'terminal', 'overseer', or 'quickfix'
          ordering = "start", -- 'start', 'focus', or 'none'
          terminal = {
            name = "Main Terminal",
            prefix_name = "[CMakeTools]: ",
            split_direction = "horizontal", -- 'horizontal' or 'vertical'
            split_size = 11,
            single_terminal_per_instance = true,
            single_terminal_per_tab = true,
            keep_terminal_static_location = true,
            auto_scroll = true,
          },
        },

        cmake_notifications = {
          runner = { enabled = true },
          executor = { enabled = true },
          spinner = { "⠋", "⠙", "⠹", "⠸", "⠼", "⠴", "⠦", "⠧", "⠇", "⠏" },
          refresh_rate_ms = 100,
        },

        cmake_executor = {
          name = "quickfix", -- 'quickfix', 'terminal', or 'overseer'
          opts = {},
          default_opts = {
            quickfix = {
              show = "always", -- "always", "only_on_error"
              position = "belowright",
              size = 10,
              encoding = "utf-8",
              auto_close_when_success = true, 
            },
          },
        },

        -- Debugger configuration (requires nvim-dap)
        cmake_dap_configuration = {
          name = "cpp",
          type = "codelldb", -- Ensure you have codelldb or cppdbg installed via Mason
          request = "launch",
          stopOnEntry = false,
          runInTerminal = true,
          console = "integratedTerminal",
        },
      }
    end,
  },
}
