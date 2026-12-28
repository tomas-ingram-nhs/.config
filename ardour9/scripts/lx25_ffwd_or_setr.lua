ardour({
	["type"] = "EditorAction",
	["name"] = "LX25: Fast Forward / Set Loop End",
	["license"] = "MIT",
	["author"] = "User",
})

function factory()
	return function()
		if _G.lx25_shift_down then
			Editor:access_action("Common", "finish-loop-range")
		else
			Editor:access_action("Transport", "Forward")
		end
	end
end
