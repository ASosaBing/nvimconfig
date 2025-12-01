-- 1. Define the detection logic locally
local function is_opengl_project()
  local cwd = vim.fn.getcwd()
  local cmake_path = cwd .. "/CMakeLists.txt"
  
  -- Check CMakeLists.txt for keywords (glad, glfw, opengl)
  local file = io.open(cmake_path, "r")
  if file then
    local content = file:read("*a")
    file:close()
    if content then
      content = content:lower()
      if content:find("glad") or content:find("glfw") or content:find("opengl") then
        return true
      end
    end
  end

  -- Check for common OpenGL include folders
  if vim.fn.isdirectory(cwd .. "/glad") == 1 or vim.fn.isdirectory(cwd .. "/include/GL") == 1 then
    return true
  end

  return false
end

return {
  -- Spec 1: Install vurentjie/cmp-gl
  {
    "vurentjie/cmp-gl",
    ft = { "c", "cpp" }, -- Only load on C/C++ files
    cond = is_opengl_project, -- Only if it's a GL project
    config = function()
      -- This specific repo recommends enabling 'move_cursor' for better interaction
      require("cmp_gl").setup({
        move_cursor = true,
      })
    end,
  },

  -- Spec 2: Extend nvim-cmp with the 'cmp_gl' source
  {
    "hrsh7th/nvim-cmp",
    opts = function(_, opts)
      -- Only modify cmp sources if we are in an OpenGL project
      if is_opengl_project() then
        opts.sources = opts.sources or {}
        
        -- Insert 'cmp_gl' at index 1 to give it higher priority than LSP
        -- Note: The source name for this repo is "cmp_gl", NOT "gl"
        table.insert(opts.sources, 1, {
          name = "cmp_gl",
          priority = 1100, -- Higher than standard LSP (usually 1000)
        })
      end
      
      return opts
    end,
  },
}
