local S = minetest.get_translator("narrator")
narrator = {tracks = {}, locations = {}}
narrator.tracks = {{name="lobby", length=60, lengthhr="1:00"}}

local playername = ''
local modname = minetest.get_current_modname()
local modpath = minetest.get_modpath(modname)

narrator.get_sound_from_text = function(textid)
	id = nill
	for pid in pairs(narrator.tracks) do
		if narrator.tracks[pid].name == textid then
			id = pid
			minetest.log("[narrator] Found id: ".. id)
		end
	end
	if id == nil then 
		return false
	end
	local track=narrator.tracks[id]
	if not track then
		return false
	end
	return track
end


narrator.play_track = function(sid)
	local track = narrator.get_sound_from_text(sid)
	if not track then return end
	local player =  minetest.get_player_by_name(playername)

	if narrator.playing then
		narrator.stop_track()
	else
		local handle = minetest.sound_play(track.name, {to_player=player, gain=1})
		if handle then
			narrator.handles = handle
		end
	end
	narrator.playing = id
	narrator.track_time_left = track.length
end

narrator.stop_track = function()
	minetest.sound_stop(narrator.handles)
	narrator.playing=false
	narrator.handles=nil
	narrator.track_time_left = 0
end

minetest.register_chatcommand("start", {
	params = "",
	description = "Starts game",
	privs = {shout = true},
	func = function(name)
		playername = name
		player = minetest.get_player_by_name(playername)
		player:set_pos({x = 12, y = 11, z = 12})
		narrator.play_track("lobby")
	end
})
