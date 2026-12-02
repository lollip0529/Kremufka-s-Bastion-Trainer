clone ~-2 ~48 ~96 ~-1 ~48 ~96 1004 254 -1007 replace force
setblock ~-2 ~48 ~96 minecraft:air
setblock ~-1 ~48 ~96 minecraft:structure_block{mode:"SAVE",posX:1,posY:0,posZ:0,sizeX:48,sizeY:48,sizeZ:32,ignoreEntities:0b,powered:0b,showboundingbox:0b,integrity:1.0f}
data modify block ~-1 ~48 ~96 name set from storage kbt:savestate_library definition.full[15]
execute if score #ss_tile_load kbt.settings matches 1 run data merge block ~-1 ~48 ~96 {mode:"LOAD"}
setblock ~-2 ~48 ~96 minecraft:redstone_block
setblock ~-2 ~48 ~96 minecraft:air
clone 1004 254 -1007 1005 254 -1007 ~-2 ~48 ~96 replace force
setblock 1004 254 -1007 minecraft:air
setblock 1005 254 -1007 minecraft:air
