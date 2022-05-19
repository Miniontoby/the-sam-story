local S = minetest.get_translator("engine")

local playername = ''
local modname = minetest.get_current_modname()
local modpath = minetest.get_modpath(modname)

local open = io.open
read_file = function(path)
	local file = open(path, "rb")
	if not file then return nil end
	local content = file:read "*a"
	file:close()
	return content
end

load_game = function()
	worldedit.deserialize({x = 0, y = 10, z = 0}, read_file(modpath .. "/schems/spawn.we"))
	worldedit.deserialize({x = 10, y = 10, z = 10}, read_file(modpath .. "/schems/startbox.we"))
end

minetest.register_on_joinplayer(function(player)
	player:set_physics_override({speed = 1})
	player:set_pos({x = 2, y = 11, z = 2})
	minetest.chat_send_player(player:get_player_name(), S("Use /start to start!"))
end)

minetest.after(1, function()
	load_game()
end)
