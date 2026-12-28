ardour({
	["type"] = "EditorAction",
	["name"] = "LX25: Loop / Jump to Start",
	["license"] = "MIT",
	["author"] = "User",
})

function factory()
	return function()
		if _G.lx25_shift_down then
			Editor:access_action("Transport", "GotoStart")
		else
			Editor:access_action("Transport", "Loop")
		end
	end
end
