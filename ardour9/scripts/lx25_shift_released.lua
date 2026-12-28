ardour({
	["type"] = "EditorAction",
	["name"] = "LX25: Shift Released",
	["license"] = "MIT",
	["author"] = "User",
})

function factory()
	return function()
		_G.lx25_shift_down = false
	end
end
