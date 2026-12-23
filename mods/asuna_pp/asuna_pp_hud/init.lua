local player_huds = {}

-- Calculate a 0–20 icon count (10 full icons, 2 half-units each)
local function get_mana_stat(name)
    local current = mana.get(name)
    local max = mana.getmax(name)
    if max <= 0 then
        return 0
    end
    return math.floor((current / max) * 20 + 0.5)
end

minetest.register_on_joinplayer(function(player)
    local name = player:get_player_name()
    player_huds[name] = player:hud_add({
        type = "statbar",
        position = {x = 0.5, y = 1},
        text = "filled.png",
        text2 = "empty.png",
        number = get_mana_stat(name),
        item = 20,
        direction = 0,
        size = {x = 24, y = 24},
        offset = {x = 25, y = -(48 + 24 + 16)},
    })
end)

minetest.register_on_leaveplayer(function(player)
    player_huds[player:get_player_name()] = nil
end)

local timer = 0
minetest.register_globalstep(function(dtime)
    timer = timer + dtime
    if timer < 0.2 then
        return
    end
    timer = 0

    for _, player in ipairs(minetest.get_connected_players()) do
        local name = player:get_player_name()
        local hud_id = player_huds[name]
        if hud_id then
            player:hud_change(hud_id, "number", get_mana_stat(name))
        end
    end
end)

