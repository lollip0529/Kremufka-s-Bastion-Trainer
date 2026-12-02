clone ~94 ~48 ~96 ~95 ~48 ~96 1004 254 -1007 replace force
setblock ~94 ~48 ~96 minecraft:air
setblock ~95 ~48 ~96 minecraft:structure_block{mode:"SAVE",posX:1,posY:0,posZ:0,sizeX:32,sizeY:48,sizeZ:32,ignoreEntities:0b,powered:0b,showboundingbox:0b,integrity:1.0f}
data modify block ~95 ~48 ~96 name set from storage kbt:savestate_library definition.full[17]
execute if score #ss_tile_load kbt.settings matches 1 run data merge block ~95 ~48 ~96 {mode:"LOAD"}
setblock ~94 ~48 ~96 minecraft:redstone_block
setblock ~94 ~48 ~96 minecraft:air
clone 1004 254 -1007 1005 254 -1007 ~94 ~48 ~96 replace force
setblock 1004 254 -1007 minecraft:air
setblock 1005 254 -1007 minecraft:air
