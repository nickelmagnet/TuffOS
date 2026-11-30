vim.g.mapleader = " "

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.signcolumn = "yes"
vim.opt.cursorline = true
vim.opt.termguicolors = true
vim.opt.mouse = "a"

vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true
vim.opt.smartindent = true

vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = true
vim.opt.incsearch = true

vim.opt.clipboard = "unnamedplus"
vim.opt.hidden = true
vim.opt.wildmenu = true
vim.opt.wildmode = "longest:full,full"

local map = vim.keymap.set

map("n", "<leader>w", "<cmd>w<CR>", { silent = true, desc = "Save" })
map("n", "<leader>q", "<cmd>q<CR>", { silent = true, desc = "Quit" })
map("n", "<leader>h", "<cmd>nohlsearch<CR>", { silent = true, desc = "Clear search" })

map("n", "<C-h>", "<C-w>h", { desc = "Left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Right window" })

map("n", "n", "nzzzv", { desc = "Next search result" })
map("n", "N", "Nzzzv", { desc = "Previous search result" })

vim.g.netrw_banner = 0
vim.g.netrw_liststyle = 3

map("n", "<leader>e", "<cmd>Lex 30<CR>", {
    silent = true,
    desc = "File explorer",
})

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable",
        lazypath,
    })
end

vim.opt.rtp:prepend(lazypath)

require("lazy").setup({

    -- {
    --     "sainnhe/gruvbox-material",
    --     lazy = false,
    --     priority = 1000,
    --     config = function()
    --         vim.g.gruvbox_material_background = "medium"
    --         vim.g.gruvbox_material_better_performance = 1
    --         vim.opt.background = "dark"
    --         vim.cmd.colorscheme("gruvbox-material")
    --     end,
    -- },

    {
        "mason-org/mason.nvim",
        opts = {},
    },

    {
        "mason-org/mason-lspconfig.nvim",
        dependencies = {
            "mason-org/mason.nvim",
            "neovim/nvim-lspconfig",
        },
        opts = {
            ensure_installed = {
                "clangd",
                "pyright",
            },
            automatic_enable = true,
        },
    },

    {
        "neovim/nvim-lspconfig",
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
        },
        config = function()
            local capabilities =
                require("cmp_nvim_lsp").default_capabilities()

            vim.lsp.config("clangd", {
                capabilities = capabilities,
            })

            vim.lsp.config("pyright", {
                capabilities = capabilities,
            })

            vim.api.nvim_create_autocmd("LspAttach", {
                callback = function(event)
                    local opts = { buffer = event.buf, silent = true }

                    map("n", "gd", vim.lsp.buf.definition,
                        vim.tbl_extend("force", opts, {
                            desc = "Go to definition",
                        }))

                    map("n", "gD", vim.lsp.buf.declaration,
                        vim.tbl_extend("force", opts, {
                            desc = "Go to declaration",
                        }))

                    map("n", "gr", vim.lsp.buf.references,
                        vim.tbl_extend("force", opts, {
                            desc = "Find references",
                        }))

                    map("n", "K", vim.lsp.buf.hover,
                        vim.tbl_extend("force", opts, {
                            desc = "Hover",
                        }))

                    map("n", "<leader>rn", vim.lsp.buf.rename,
                        vim.tbl_extend("force", opts, {
                            desc = "Rename",
                        }))

                    map("n", "<leader>ca", vim.lsp.buf.code_action,
                        vim.tbl_extend("force", opts, {
                            desc = "Code action",
                        }))

                    map("n", "[d", vim.diagnostic.goto_prev,
                        vim.tbl_extend("force", opts, {
                            desc = "Previous diagnostic",
                        }))

                    map("n", "]d", vim.diagnostic.goto_next,
                        vim.tbl_extend("force", opts, {
                            desc = "Next diagnostic",
                        }))

                    map("n", "<leader>lf", function()
                        vim.lsp.buf.format({ async = true })
                    end, vim.tbl_extend("force", opts, {
                        desc = "Format",
                    }))

                    map("n", "<leader>d", vim.diagnostic.open_float,
                        vim.tbl_extend("force", opts, {
                            desc = "Diagnostic",
                        }))
                end,
            })

            vim.diagnostic.config({
                virtual_text = true,
                signs = true,
                underline = true,
                update_in_insert = false,
                float = {
                    border = "rounded",
                },
            })
        end,
    },

    {
        "hrsh7th/nvim-cmp",
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-buffer",
            "hrsh7th/cmp-path",
            "L3MON4D3/LuaSnip",
            "saadparwaiz1/cmp_luasnip",
        },
        config = function()
            local cmp = require("cmp")
            local luasnip = require("luasnip")

            cmp.setup({
                snippet = {
                    expand = function(args)
                        luasnip.lsp_expand(args.body)
                    end,
                },

                completion = {
                    completeopt = "menu,menuone,noselect",
                },

                mapping = cmp.mapping.preset.insert({
                    ["<C-Space>"] = cmp.mapping.complete(),

                    ["<CR>"] = cmp.mapping.confirm({
                        select = true,
                    }),

                    ["<Tab>"] = cmp.mapping(function(fallback)
                        if cmp.visible() then
                            cmp.select_next_item()
                        elseif luasnip.expand_or_jumpable() then
                            luasnip.expand_or_jump()
                        else
                            fallback()
                        end
                    end, { "i", "s" }),

                    ["<S-Tab>"] = cmp.mapping(function(fallback)
                        if cmp.visible() then
                            cmp.select_prev_item()
                        elseif luasnip.jumpable(-1) then
                            luasnip.jump(-1)
                        else
                            fallback()
                        end
                    end, { "i", "s" }),
                }),

                sources = {
                    { name = "nvim_lsp" },
                    { name = "luasnip" },
                    { name = "buffer" },
                    { name = "path" },
                },
            })
        end,
    },

    {
        "nvim-treesitter/nvim-treesitter",
        branch = "master",
        lazy = false,
        build = ":TSUpdate",
        config = function()
            require("nvim-treesitter.configs").setup({
                ensure_installed = {
                    "c",
                    "cpp",
                    "python",
                    "lua",
                    "vim",
                    "vimdoc",
                    "query",
                },
                highlight = {
                    enable = true,
                },
                indent = {
                    enable = true,
                },
            })
        end,
    },
})
