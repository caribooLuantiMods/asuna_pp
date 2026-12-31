local function apply_legacy_inventory(player)
	local name = player:get_player_name()

	-- 1. Set i3's per-player legacy inventory flag
	if i3 and i3.data and i3.data[name] then
		i3.data[name].legacy_inventory = true
	end

	-- 3. Refresh the i3 inventory formspec
	if i3 and i3.set_fs then
		i3.set_fs(player)
	end
end

-- Delay slightly on join so i3 finishes initializing i3.data[name] first
core.register_on_joinplayer(function(player)
	core.after(0.1, function()
		if player and player:is_player() then
			apply_legacy_inventory(player)
		end
	end)
end)
