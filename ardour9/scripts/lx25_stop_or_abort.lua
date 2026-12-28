ardour({
	["type"] = "EditorAction",
	["name"] = "LX25: Stop / Abort Take",
	["license"] = "MIT",
	["author"] = "User",
})

function factory()
	return function()
		if _G.lx25_shift_down then
			Editor:access_action("Transport", "ToggleRollForgetCapture")
		else
			Editor:access_action("Transport", "Stop")
		end
	end
end
