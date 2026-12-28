ardour({
	["type"] = "EditorAction",
	["name"] = "LX25: Play / Toggle Metronome",
	["license"] = "MIT",
	["author"] = "User",
})

function factory()
	return function()
		if _G.lx25_shift_down then
			Editor:access_action("Transport", "ToggleClick")
		else
			Editor:access_action("Transport", "Roll")
		end
	end
end
