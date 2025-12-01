-- Logic to detect if the current project uses OpenGL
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
  {
    "tikhomirov/vim-glsl",
    -- Lazy load specifically on shader filetypes
    ft = { "glsl", "vert", "frag", "geom", "tesc", "tese", "comp" },
    -- Only load if we are inside a detected OpenGL project
    cond = is_opengl_project,
    setup = function()
      -- Optional: ensure filetype detection works for files without extensions if needed
      vim.g.glsl_default_extensions = 1
    end,
  },
}
