local M = {}

-- The specific flags requested
local flags = {
    "-fcolor-diagnostics",
    "-fansi-escape-codes",
    "-g",
    "-ggdb",
    "-pedantic-errors",
    "-Wall",
    "-Weffc++",
    "-Wextra",
    "-Wconversion",
    "-Wsign-conversion",
    "-Werror",
    "-Wshadow",
    "-std=c++20",
}

-- Join flags into a single string
local flags_str = table.concat(flags, " ")

-- Command: :RunCpp <file_path> <executable_name>
-- Usage: :RunCpp main.cpp app
vim.api.nvim_create_user_command('RunCpp', function(opts)
    local args = opts.fargs
    
    -- Validation: Ensure 2 arguments
    if #args < 2 then
        print("Usage: :RunCpp <file.cpp> <output_name>")
        return
    end

    local file = args[1]
    local exe_name = args[2]

    -- Construct the command
    -- 1. Compile with flags
    -- 2. && (if successful)
    -- 3. Run the executable (./exe_name)
    local cmd = string.format("clang++ %s %s -o %s.exe && .\\%s.exe", flags_str, file, exe_name, exe_name)

    -- Execute in a split terminal so you can see the colored output
    vim.cmd('sp | term ' .. cmd)
end, { 
    nargs = '+',       -- Accepts multiple arguments
    complete = 'file'  -- Autocomplete filenames for the first argument
})

-- Command: :RunAllCpp <executable_name>
-- Usage: :RunAllCpp app
vim.api.nvim_create_user_command('RunCppAll', function(opts)
    local args = opts.fargs

    -- Validation: Ensure 1 argument
    if #args < 1 then
        print("Usage: :RunCppAll <output_name>")
        return
    end

    local exe_name = args[1]

    -- Construct the command using *.cpp wildcard
    local cmd = string.format("clang++ %s *.cpp -o %s.exe && ./%s.exe", flags_str, exe_name, exe_name)

    -- Execute in a split terminal
    vim.cmd('sp | term ' .. cmd)
end, { 
    nargs = 1 -- Accepts exactly 1 argument
})

return M
