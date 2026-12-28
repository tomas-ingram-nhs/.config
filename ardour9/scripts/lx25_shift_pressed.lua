ardour({
	["type"] = "EditorAction",
	["name"] = "LX25: Shift Pressed",
	["license"] = "MIT",
	["author"] = "User",
})

function factory()
	return function()
		_G.lx25_shift_down = true
	end
end
