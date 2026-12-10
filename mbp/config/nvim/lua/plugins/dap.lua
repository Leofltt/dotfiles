-- Debugging (DAP): LLDB (codelldb + Apple Xcode lldb-dap) and Python (debugpy)

return {
	{
		"mfussenegger/nvim-dap",
		dependencies = {
			{ "rcarriga/nvim-dap-ui", dependencies = { "nvim-neotest/nvim-nio" } },
			{ "theHamsta/nvim-dap-virtual-text", opts = {} },
			{
				"jay-babu/mason-nvim-dap.nvim",
				dependencies = { "mason-org/mason.nvim" },
				opts = {
					ensure_installed = { "codelldb", "python" },
					automatic_installation = true,
					handlers = {},
				},
			},
		},
		keys = {
			{
				"<F5>",
				function()
					require("dap").continue()
				end,
				desc = "Debug: Start / Continue",
			},
			{
				"<F10>",
				function()
					require("dap").step_over()
				end,
				desc = "Debug: Step Over",
			},
			{
				"<F11>",
				function()
					require("dap").step_into()
				end,
				desc = "Debug: Step Into",
			},
			{
				"<F12>",
				function()
					require("dap").step_out()
				end,
				desc = "Debug: Step Out",
			},
			{
				"<leader>dc",
				function()
					require("dap").continue()
				end,
				desc = "Continue",
			},
			{
				"<leader>do",
				function()
					require("dap").step_over()
				end,
				desc = "Step Over",
			},
			{
				"<leader>di",
				function()
					require("dap").step_into()
				end,
				desc = "Step Into",
			},
			{
				"<leader>dO",
				function()
					require("dap").step_out()
				end,
				desc = "Step Out",
			},
			{
				"<leader>db",
				function()
					require("dap").toggle_breakpoint()
				end,
				desc = "Toggle Breakpoint",
			},
			{
				"<leader>dB",
				function()
					local cond = vim.fn.input("Breakpoint condition: ")
					if cond ~= "" then
						require("dap").set_breakpoint(cond)
					end
				end,
				desc = "Conditional Breakpoint",
			},
			{
				"<leader>dR",
				function()
					require("dap").repl.toggle()
				end,
				desc = "Toggle LLDB/DAP REPL",
			},
			{
				"<leader>dl",
				function()
					require("dap").run_last()
				end,
				desc = "Run Last",
			},
			{
				"<leader>dt",
				function()
					require("dap").terminate()
				end,
				desc = "Terminate",
			},
			{
				"<leader>duu",
				function()
					local dapui = require("dapui")
					local any_open = false
					for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
						if vim.api.nvim_win_get_config(win).relative == "" then
							local ft = vim.bo[vim.api.nvim_win_get_buf(win)].filetype
							if ft:match("^dapui_") or ft == "dap-repl" then
								any_open = true
								break
							end
						end
					end
					if any_open then
						dapui.close()
					else
						dapui.open()
					end
				end,
				desc = "Toggle All DAP UI",
			},
			{
				"<leader>dul",
				function()
					require("dapui").toggle({ layout = 1 })
				end,
				desc = "Toggle DAP UI Left (Variables/Stacks/Breakpoints/Watches)",
			},
			{
				"<leader>dub",
				function()
					local dapui = require("dapui")
					dapui.toggle({ layout = 2 })
					dapui.toggle({ layout = 3 })
				end,
				desc = "Toggle DAP UI Bottom (REPL + Console)",
			},
			{
				"<leader>dur",
				function()
					require("dapui").toggle({ layout = 2 })
				end,
				desc = "Toggle DAP UI REPL",
			},
			{
				"<leader>duc",
				function()
					require("dapui").toggle({ layout = 3 })
				end,
				desc = "Toggle DAP UI Console",
			},
			{
				"<leader>duR",
				function()
					require("dapui").open({ reset = true })
				end,
				desc = "Reset DAP UI Layout",
			},
			{
				"<leader>de",
				function()
					require("dapui").eval()
				end,
				mode = { "n", "v" },
				desc = "Eval expression",
			},
			{
				"<leader>dC",
				function()
					require("dap").run_to_cursor()
				end,
				desc = "Run to Cursor",
			},
			{
				"<leader>dk",
				function()
					require("dap").up()
				end,
				desc = "Stack Frame Up",
			},
			{
				"<leader>dj",
				function()
					require("dap").down()
				end,
				desc = "Stack Frame Down",
			},
			{
				"<leader>dw",
				function()
					local expr = vim.fn.expand("<cword>")
					if expr == "" then
						expr = vim.fn.input("Watch expression: ")
					end
					if expr ~= "" then
						require("dapui").elements.watches.add(expr)
					end
				end,
				desc = "Watch Word Under Cursor",
			},
			{
				"<leader>dW",
				function()
					local session = require("dap").session()
					if not session then
						vim.notify("No active debug session", vim.log.levels.WARN)
						return
					end
					local expr = vim.fn.expand("<cword>")
					if expr == "" then
						expr = vim.fn.input("Watchpoint variable: ")
					end
					if expr == "" then
						return
					end
					session:request("evaluate", {
						expression = "`watchpoint set variable " .. expr,
						frameId = session.current_frame and session.current_frame.id or nil,
						context = "repl",
					}, function(err, resp)
						if err then
							vim.notify("Watchpoint failed: " .. tostring(err.message or err), vim.log.levels.ERROR)
						else
							local msg = (resp and resp.result and resp.result ~= "")
									and resp.result
								or ("Watchpoint set on " .. expr)
							vim.notify(msg, vim.log.levels.INFO)
						end
					end)
				end,
				desc = "Watchpoint Under Cursor",
			},
			{
				"<leader>dx",
				function()
					require("dap").clear_breakpoints()
				end,
				desc = "Clear All Breakpoints",
			},
			{
				"<leader>dL",
				function()
					local msg = vim.fn.input("Log point message: ")
					if msg ~= "" then
						require("dap").set_breakpoint(nil, nil, msg)
					end
				end,
				desc = "Logpoint",
			},
			{ "<leader>dn", "<Cmd>DapNew<CR>", desc = "New Debug Session" },
			{
				"<leader>ds",
				function()
					local dui = require("dapui")
					local stacks_id = vim.fn.bufwinid("Dap Stacks")
					if stacks_id == -1 then
						dui.float_element("stacks", { enter = true })
					else
						vim.api.nvim_set_current_win(stacks_id)
					end
				end,
				desc = "Jump to stacks",
			},
			{
				"<leader>dv",
				function()
					local dui = require("dapui")
					local scopes_id = vim.fn.bufwinid("Dap Scopes")
					if scopes_id == -1 then
						dui.float_element("scopes", { enter = true })
					else
						vim.api.nvim_set_current_win(scopes_id)
					end
				end,
				desc = "Jump to variables",
			},
			{
				"<leader>dp",
				function()
					local dui = require("dapui")
					local breakpoints_id = vim.fn.bufwinid("Dap Breakpoints")
					if breakpoints_id == -1 then
						dui.float_element("breakpoints", { enter = true })
					else
						vim.api.nvim_set_current_win(breakpoints_id)
					end
				end,
				desc = "Jump to breakpoints",
			},
			{
				"<leader>dr",
				function()
					local dui = require("dapui")
					local repl_id = vim.fn.bufwinid("\\[dap-repl")
					if repl_id == -1 then
						dui.float_element("repl", { enter = true })
					else
						vim.api.nvim_set_current_win(repl_id)
					end
				end,
				desc = "Jump to repl",
			},
			{ "<leader>dfs", function() require("dapui").float_element("stacks", { enter = true }) end, desc = "Open stacks in floating window" },
			{ "<leader>dfv", function() require("dapui").float_element("scopes", { enter = true }) end, desc = "Open variables in floating window" },
			{ "<leader>dfp", function() require("dapui").float_element("breakpoints", { enter = true }) end, desc = "Open breakpoints in floating window" },
			{ "<leader>dfr", function() require("dapui").float_element("repl", { enter = true }) end, desc = "Open repl in floating window" },
		},
		config = function()
			local dap = require("dap")
			local dapui = require("dapui")

			dapui.setup({
				layouts = {
					{
						elements = {
							{ id = "scopes", size = 0.25 },
							{ id = "breakpoints", size = 0.25 },
							{ id = "stacks", size = 0.25 },
							{ id = "watches", size = 0.25 },
						},
						position = "left",
						size = 40,
					},
					{
						elements = {
							{ id = "repl", size = 1 },
						},
						position = "bottom",
						size = 10,
					},
					{
						elements = {
							{ id = "console", size = 1 },
						},
						position = "bottom",
						size = 10,
					},
				},
				element_mappings = {
					stacks = {
						open = "<CR>",
						expand = "o",
					},
					breakpoints = {
						open = "<CR>",
						expand = "o",
					},
				},
			})

			dap.listeners.before.attach.dapui_config = function()
				dapui.open()
			end
			dap.listeners.before.launch.dapui_config = function()
				dapui.open()
			end

			-- Resolve Apple Xcode's native lldb-dap on macOS
			local lldb_dap_cmd = vim.fn.exepath("lldb-dap")
			if lldb_dap_cmd == "" then
				for _, candidate in ipairs({
					"/Applications/Xcode.app/Contents/Developer/usr/bin/lldb-dap",
					"/Library/Developer/CommandLineTools/usr/bin/lldb-dap",
				}) do
					if vim.fn.executable(candidate) == 1 then
						lldb_dap_cmd = candidate
						break
					end
				end
			end

			if lldb_dap_cmd ~= "" then
				dap.adapters.lldb = {
					type = "executable",
					command = lldb_dap_cmd,
					name = "lldb",
				}
			end

			-- Resolve Mason's codelldb (fallback to PATH)
			local mason_codelldb = vim.fn.stdpath("data") .. "/mason/bin/codelldb"
			local codelldb_cmd = vim.fn.executable(mason_codelldb) == 1 and mason_codelldb or vim.fn.exepath("codelldb")
			if codelldb_cmd ~= "" then
				dap.adapters.codelldb = {
					type = "server",
					port = "${port}",
					executable = {
						command = codelldb_cmd,
						args = { "--port", "${port}" },
					},
				}
			end

			local function pick_executable()
				return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
			end

			dap.configurations.cpp = {
				{
					name = "Launch executable (codelldb)",
					type = "codelldb",
					request = "launch",
					program = pick_executable,
					cwd = "${workspaceFolder}",
					stopOnEntry = false,
				},
				{
					name = "Launch executable (Apple lldb-dap)",
					type = "lldb",
					request = "launch",
					program = pick_executable,
					cwd = "${workspaceFolder}",
					stopOnEntry = false,
					args = {},
				},
				{
					name = "Attach to process (codelldb)",
					type = "codelldb",
					request = "attach",
					pid = function()
						return require("dap.utils").pick_process()
					end,
					cwd = "${workspaceFolder}",
				},
				{
					name = "Attach to application (codelldb)",
					type = "codelldb",
					request = "attach",
					pid = function()
						return require("dap.utils").pick_process({
							filter = function(proc)
								return vim.startswith(proc.name, "/Applications")
							end,
						})
					end,
					cwd = "${workspaceFolder}",
				},
			}
			dap.configurations.c = dap.configurations.cpp
			dap.configurations.rust = dap.configurations.cpp
		end,
	},
}
