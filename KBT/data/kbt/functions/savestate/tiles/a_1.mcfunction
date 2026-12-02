clone ~46 ~ ~ ~47 ~ ~ 1004 254 -1007 replace force
setblock ~46 ~ ~ minecraft:air
setblock ~47 ~ ~ minecraft:structure_block{mode:"SAVE",posX:1,posY:0,posZ:0,sizeX:48,sizeY:48,sizeZ:48,ignoreEntities:0b,powered:0b,showboundingbox:0b,integrity:1.0f}
data modify block ~47 ~ ~ name set from storage kbt:savestate_library definition.full[1]
execute if score #ss_tile_load kbt.settings matches 1 run data merge block ~47 ~ ~ {mode:"LOAD"}
setblock ~46 ~ ~ minecraft:redstone_block
setblock ~46 ~ ~ minecraft:air
clone 1004 254 -1007 1005 254 -1007 ~46 ~ ~ replace force
setblock 1004 254 -1007 minecraft:air
setblock 1005 254 -1007 minecraft:air
