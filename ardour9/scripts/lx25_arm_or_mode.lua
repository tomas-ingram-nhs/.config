ardour({
	["type"] = "EditorAction",
	["name"] = "LX25: Arm / Cycle Record Mode",
	["license"] = "MIT",
	["author"] = "User",
})

function factory()
	local next_mode = {
		[ARDOUR.RecordMode.RecLayered] = ARDOUR.RecordMode.RecNonLayered,
		[ARDOUR.RecordMode.RecNonLayered] = ARDOUR.RecordMode.RecSoundOnSound,
		[ARDOUR.RecordMode.RecSoundOnSound] = ARDOUR.RecordMode.RecLayered,
	}

	return function()
		if _G.lx25_shift_down then
			if not Session then
				return
			end
			local cfg = Session:cfg()
			local cur = cfg:get_record_mode()
			cfg:set_record_mode(next_mode[cur] or ARDOUR.RecordMode.RecLayered)
		else
			Editor:access_action("Transport", "Record")
		end
	end
end
