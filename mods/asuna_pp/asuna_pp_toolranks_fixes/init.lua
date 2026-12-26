if minetest.get_modpath("toolranks") and toolranks and toolranks.add_tool then
    toolranks.add_tool("everness:hammer")
    toolranks.add_tool("everness:hammer_sharp")

    toolranks.ignore_tool("ethereal:pick_crystal")
    toolranks.ignore_tool("ethereal:sword_crystal")
    toolranks.ignore_tool("ethereal:shovel_crystal")
    toolranks.ignore_tool("ethereal:axe_crystal")
end
