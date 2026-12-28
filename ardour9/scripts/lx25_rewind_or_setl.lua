ardour({
	["type"] = "EditorAction",
	["name"] = "LX25: Rewind / Set Loop Start",
	["license"] = "MIT",
	["author"] = "User",
})

function factory()
	return function()
		if _G.lx25_shift_down then
			Editor:access_action("Common", "start-loop-range")
		else
			Editor:access_action("Transport", "Rewind")
		end
	end
end
