local S = minetest.get_translator("blocks")

minetest.register_node("blocks:floor", {
        description = S("Floor"),
        tiles = {"blocks_floor.png"},
        groups = {cracky = 1, level = 2},
})
