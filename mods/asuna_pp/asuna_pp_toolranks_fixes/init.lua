if minetest.get_modpath("toolranks") and toolranks and toolranks.add_tool and toolranks.ignore_tool then
    toolranks.add_tool("everness:hammer")
    toolranks.add_tool("everness:hammer_sharp")

    toolranks.ignore_tool("ethereal:pick_crystal")
    toolranks.ignore_tool("ethereal:sword_crystal")
    toolranks.ignore_tool("ethereal:shovel_crystal")
    toolranks.ignore_tool("ethereal:axe_crystal")

    toolranks.ignore_tool("magic_materials:axe_arcanite")
    toolranks.ignore_tool("magic_materials:hoe_arcanite")
    toolranks.ignore_tool("magic_materials:pick_arcanite")
    toolranks.ignore_tool("magic_materials:shovel_arcanite")
    toolranks.ignore_tool("magic_materials:sword_arcanite")
end

-- make rechargeable bweapons tools unrepairable
if  minetest.get_modpath("anvil") and anvil and anvil.make_unrepairable then
    if minetest.get_modpath("bweapons_bows_pack") then
        anvil.make_unrepairable("bweapons_bows_pack:crossbow")
        anvil.make_unrepairable("bweapons_bows_pack:wooden_bow")
    end
    if minetest.get_modpath("bweapons_firearms_pack") then
        anvil.make_unrepairable("bweapons_firearms_pack:double_barrel")
        anvil.make_unrepairable("bweapons_firearms_pack:grenade_launcher")
        anvil.make_unrepairable("bweapons_firearms_pack:pistol")
        anvil.make_unrepairable("bweapons_firearms_pack:rifle")
        anvil.make_unrepairable("bweapons_firearms_pack:shotgun")
    end
    if minetest.get_modpath("bweapons_magic_pack") then
        anvil.make_unrepairable("bweapons_magic_pack:staff_light")
        anvil.make_unrepairable("bweapons_magic_pack:staff_magic")
        anvil.make_unrepairable("bweapons_magic_pack:staff_void")
        anvil.make_unrepairable("bweapons_magic_pack:tome_electrosphere")
        anvil.make_unrepairable("bweapons_magic_pack:tome_iceshard")
    end
    if minetest.get_modpath("bweapons_hitech_pack") then
        anvil.make_unrepairable("bweapons_hitech_pack:laser_gun")
        anvil.make_unrepairable("bweapons_hitech_pack:missile_launcher")
        anvil.make_unrepairable("bweapons_hitech_pack:particle_gun")
        anvil.make_unrepairable("bweapons_hitech_pack:plasma_gun")
        anvil.make_unrepairable("bweapons_hitech_pack:rail_gun")
    end
end
