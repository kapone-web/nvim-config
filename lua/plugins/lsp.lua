return {
	{
		"saghen/blink.cmp",
		version = "v1",
		opts = {
		    keymap = {
			preset = "default",

			["<Tab>"] = {
			    "select_next",
			    "fallback",
			},

			["<S-Tab>"] = {
			    "select_prev",
			    "fallback",
			},

			["<CR>"] = {
			    "select_and_accept",
			    "fallback",
			},

			["<Esc>"] = {
			    "hide",
			    "fallback",
			},
		  },
		},
	},

	{
		"neovim/nvim-lspconfig",
		dependencies = {
			"saghen/blink.cmp",
		},
		config = function()
			local ok, blink = pcall(require, "blink.cmp")

			local capabilities = ok
				and blink.get_lsp_capabilities()
				or vim.lsp.protocol.make_client_capabilities()

			vim.diagnostic.config({
				virtual_text = true,
				severity_sort = true,
				float = {
					border = "rounded",
					source = "if_many",
				},
				signs = {
					text = {
						[vim.diagnostic.severity.ERROR] = "✘",
						[vim.diagnostic.severity.WARN] = "▲",
						[vim.diagnostic.severity.HINT] = "⚑",
						[vim.diagnostic.severity.INFO] = "»",
					},
				},
			})

			vim.api.nvim_create_autocmd("LspAttach", {
				group = vim.api.nvim_create_augroup("my_lsp_keymaps", { clear = true }),
				callback = function(args)
					local bufnr = args.buf

					local map = function(mode, lhs, rhs, desc)
						vim.keymap.set(mode, lhs, rhs, {
							buffer = bufnr,
							desc = desc,
						})
					end

					map("n", "K", vim.lsp.buf.hover, "Hover")
					map("n", "gd", vim.lsp.buf.definition, "Go to definition")
					map("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
					map("n", "gi", vim.lsp.buf.implementation, "Go to implementation")
					map("n", "gr", vim.lsp.buf.references, "References")
					map("n", "<leader>rn", vim.lsp.buf.rename, "Rename")
					map("n", "<leader>ca", vim.lsp.buf.code_action, "Code action")
					map("n", "gl", vim.diagnostic.open_float, "Line diagnostics")

					map({ "n", "x" }, "<leader>f", function()
						vim.lsp.buf.format({
							async = true,
						})
					end, "Format")
				end,
			})

			vim.lsp.config("clangd", {
				cmd = {
					"clangd",
					"--background-index",
					"--clang-tidy",
					"--header-insertion=never",
					"--completion-style=detailed",
				},
				filetypes = {
					"c",
					"cpp",
					"objc",
					"objcpp",
				},
				root_markers = {
					"compile_commands.json",
					"compile_flags.txt",
					".clangd",
					"Makefile",
					".git",
				},
				capabilities = capabilities,
				init_options = {
					fallbackFlags = {
						"-std=c++20",
					},
				},
			})

			vim.lsp.config("pyright", {
				cmd = {
					"pyright-langserver",
					"--stdio",
				},
				filetypes = {
					"python",
				},
				root_markers = {
					"pyproject.toml",
					"setup.py",
					"setup.cfg",
					"requirements.txt",
					".git",
				},
				capabilities = capabilities,
			})

			vim.lsp.config("lua_ls", {
				cmd = {
					"lua-language-server",
				},
				filetypes = {
					"lua",
				},
				root_markers = {
					".luarc.json",
					".luarc.jsonc",
					".git",
				},
				capabilities = capabilities,
				settings = {
					Lua = {
						runtime = {
							version = "LuaJIT",
						},
						diagnostics = {
							globals = {
								"vim",
							},
						},
						workspace = {
							checkThirdParty = false,
							library = vim.api.nvim_get_runtime_file("", true),
						},
						telemetry = {
							enable = false,
						},
					},
				},
			})

			vim.lsp.config("ts_ls", {
				cmd = {
					"typescript-language-server",
					"--stdio",
				},
				filetypes = {
					"javascript",
					"javascriptreact",
					"typescript",
					"typescriptreact",
				},
				root_markers = {
					"package.json",
					"tsconfig.json",
					"jsconfig.json",
					".git",
				},
				capabilities = capabilities,
			})

			vim.lsp.config("cssls", {
				cmd = {
					"vscode-css-language-server",
					"--stdio",
				},
				filetypes = {
					"css",
					"scss",
					"less",
				},
				root_markers = {
					"package.json",
					".git",
				},
				capabilities = capabilities,
			})

			vim.lsp.config("jsonls", {
				cmd = {
					"vscode-json-language-server",
					"--stdio",
				},
				filetypes = {
					"json",
					"jsonc",
				},
				root_markers = {
					"package.json",
					".git",
				},
				capabilities = capabilities,
			})

			vim.filetype.add({
				extension = {
					h = "c",
				},
			})

			vim.lsp.enable({
				"clangd",
				"pyright",
				"lua_ls",
				"ts_ls",
				"cssls",
				"jsonls",
			})
		end,
	},
}
