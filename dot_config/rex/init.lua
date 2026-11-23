rex.action({
	name = "newworksession",
	title = "Work: New Session",
	run = function()
		local name = rex.ui.input({
			title = "WorkSession",
			placeholder = "Session",
			value = "",
			confirm = "Create session",
		})

		if name == nil then
			return
		end

		local created, err = rex.call("session.create", {
			label = name,
			initial_windows = {
				{
					window_label = "Orchestrator",
					layout = {
						split = {
							direction = "horizontal",
							before = {
								block = {
									flavor = "com.superlogical.terminal.shell",
									options = {
										command = { "sh", "-c", 'cd "$HOME/dev/nomo-server-app" && exec pi' },
										interactive = true,
									},
								},
							},
							after = {
								block = {
									flavor = "com.superlogical.terminal.shell",
									options = {
										command = { "sh", "-c", 'cd "$HOME/dev/nomo-server-app" && nvim .ai/prompt.md' },
										interactive = true,
									},
								},
							},
						},
					},
				},
			},
		})
		if not created then
			error(err, 0)
		end

		local window = created.initial_windows[1]
		local focused, focus_err = rex.session.focus_block({
			session_id = created.session_id,
			block_id = window.block_ids[2], -- after pane (Neovim)
		})
		if not focused then
			error(focus_err, 0)
		end

		rex.client.queue("session.select", {
			session_id = created.session_id,
			window_id = window.window_id,
		})
	end,
})

for _, mod in pairs({
	{ "nvim" },
	{ "resize" },
	{
		"terminal-actions",
		{
			{ name = "lazygit", title = "Lazygit", key = "cmd+g", command = { "/opt/homebrew/bin/lazygit" } },
			{ name = "sabiql", title = "Sabiql", key = "cmd+s", command = { "/opt/homebrew/bin/sabiql" } },
			{ name = "ghdash", title = "Gh Dash", key = "cmd+h", command = { "/opt/homebrew/bin/gh", "dash" } },
			{ name = "yazi", title = "Yazi", key = "cmd+y", command = { "/opt/homebrew/bin/yazi" } },
		},
	},
}) do
	do
		local ok, extension = pcall(require, mod[1])
		if ok then
			extension.setup(mod[2] or {})
		end
	end
end

rex.bind("cmd+z", "pane.zoom")

-- >>> md-viewer: Cmd-F binding (managed by md-viewer setup; edits are replaced) >>>
local function md_viewer_pane(block)
	if block == nil then
		return false
	end
	local terminal = "com.superlogical.terminal"
	local process = rex.block.call(terminal, "process", { block_id = block })
	if process ~= nil then
		return process.foreground ~= nil and process.foreground.name == "md-viewer"
	end
	local listed = rex.session.list_blocks({})
	for _, entry in ipairs((listed or {}).blocks or {}) do
		if entry.block_id == block then
			return entry.label == "md-viewer"
		end
	end
	return false
end

rex.action({
	name = "md_viewer_find",
	title = "Find (md-viewer aware)",
	description = "Opens md-viewer's find in an md-viewer pane and Rex's Find everywhere else.",
	run = function(ctx, args)
		if md_viewer_pane(ctx.block_id) then
			local _, err =
				rex.block.call("com.superlogical.terminal", "write", { block_id = ctx.block_id, data = "\27[102;9u" })
			if err == nil then
				return { target = "md-viewer" }
			end
		end
		rex.client.queue("client.find.open")
		return { target = "rex" }
	end,
})

rex.bind("cmd+f", "md_viewer_find")
-- <<< md-viewer <<<
