vim.cmd.colorscheme "catppuccin"

-- base language highlights 
vim.api.nvim_set_hl(0, "cppStructure", { fg = "#cba6f7" })
vim.api.nvim_set_hl(0, "cTypeQualifier", { fg = "#cba6f7" });
vim.api.nvim_set_hl(0, "cStructure", { fg = "#cba6f7" });

--vim.api.nvim_set_hl(0, "@lsp.mod.declaration.cpp", { fg = "#74c7ec" })

-- Class highlights
vim.api.nvim_set_hl(0, "@lsp.typemod.class.constructorOrDestructor", { fg = "#b4befe" })
vim.api.nvim_set_hl(0, "@lsp.type.typeParameter.cpp", { link = "Type" })
--vim.api.nvim_set_hl(0, "@lsp.typemod.class.definition.cpp", { fg="#eba0ac" })

-- namespace highlights
--vim.api.nvim_set_hl(0, "@lsp.typemod.namespace.declaration.cpp", { fg = "#b4befe"})
--vim.api.nvim_set_hl(0, "@lsp.typemod.namespace.globalScope.cpp", { link = "@module" })

-- variable highlights 
vim.api.nvim_set_hl(0, "@lsp.typemod.variable.declaration.cpp", { fg="#cdd6f4" })
vim.api.nvim_set_hl(0, "@lsp.typemod.variable.defaultLibrary.cpp", { fg = "#cdd6f4" })
vim.api.nvim_set_hl(0, "@lsp.typemod.typeParameter.declaration.cpp", { fg = "#f9e2af" })


-- function highlights
vim.api.nvim_set_hl(0, "@lsp.typemod.method.declaration.cpp", { link = "Function" })
vim.api.nvim_set_hl(0, "@lsp.typemod.parameter.declaration.cpp", { fg = "#cdd6f4"})
vim.api.nvim_set_hl(0, "@lsp.typemod.function.declaration.cpp", { link = "Function" })
--vim.api.nvim_set_hl(0, "@lsp.typemod.function.globalScope.cpp", { link = "Function" })
vim.api.nvim_set_hl(0, "@lsp.typemod.class.defaultLibrary.cpp", { link = "Type" })

vim.api.nvim_set_hl(0, "@lsp.type.class.cpp", { fg ="#eba0ac" })

-- misc
vim.api.nvim_set_hl(0, "@lsp.typemod.defaultLibrary.cpp", { link = "Type" })
--vim.api.nvim_set_hl(0, "@lsp.typemod.class.globalScope.cpp", { link = "Type" })
