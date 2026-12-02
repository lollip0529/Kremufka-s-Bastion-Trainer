clone ~70 ~ ~24 ~71 ~ ~24 1004 254 -1007 replace force
setblock ~70 ~ ~24 minecraft:air
setblock ~71 ~ ~24 minecraft:structure_block{mode:"SAVE",posX:1,posY:0,posZ:0,sizeX:48,sizeY:48,sizeZ:48,ignoreEntities:0b,powered:0b,showboundingbox:0b,integrity:1.0f}
data modify block ~71 ~ ~24 name set from storage kbt:savestate_library definition.fast[4]
execute if score #ss_tile_load kbt.settings matches 1 run data merge block ~71 ~ ~24 {mode:"LOAD"}
setblock ~70 ~ ~24 minecraft:redstone_block
setblock ~70 ~ ~24 minecraft:air
clone 1004 254 -1007 1005 254 -1007 ~70 ~ ~24 replace force
setblock 1004 254 -1007 minecraft:air
setblock 1005 254 -1007 minecraft:air
