require("nvchad.configs.lspconfig").defaults()
vim.lsp.config.clangd = {
  cmd = {
    'clangd',
    '--clang-tidy',
    '--background-index',
    '--offset-encoding=utf-8',
  },
  root_markers = {'.clangd', 'compile_commands.json'},
  filetypes = {'c', 'cpp'}
}





vim.lsp.config.glsl_analyzer = {
-- Command to start the server (Mason manages the path automatically)
  cmd = { 'glsl_analyzer' },
  -- Filetypes to attach to
  filetypes = { 'glsl', 'vert', 'frag', 'geom', 'tesc', 'tese', 'comp' },
  -- Modern root directory detection
  root_dir = function(fname)
    return vim.fs.root(fname, { 'compile_commands.json', '.git' })
  end,
  -- Enable snippet support and autocompletion capabilities
  capabilities = require('cmp_nvim_lsp').default_capabilities(),



}


local servers = { "clangd", "glsl_analyzer", "neocmakelsp" }


vim.lsp.enable(servers)
-- read :h vim.lsp.config for changing options of lsp servers

