execute if score #ss_tile_load kbt.settings matches 1 run function kbt:savestate/buried/shell
# Each temporary block sits in a verified netherrack corner, clear of the captured tiles.
setblock ~8 ~24 ~8 minecraft:structure_block{mode:"SAVE",posX:16,posY:-24,posZ:10,sizeX:48,sizeY:48,sizeZ:48,ignoreEntities:0b,powered:0b,showboundingbox:0b,integrity:1.0f}
data modify block ~8 ~24 ~8 name set from storage kbt:savestate_library definition.fast[0]
execute if score #ss_tile_load kbt.settings matches 1 run data merge block ~8 ~24 ~8 {mode:"LOAD"}
setblock ~7 ~24 ~8 minecraft:redstone_block
setblock ~7 ~24 ~8 minecraft:netherrack
setblock ~8 ~24 ~8 minecraft:netherrack
setblock ~8 ~24 ~114 minecraft:structure_block{mode:"SAVE",posX:16,posY:-24,posZ:-48,sizeX:48,sizeY:48,sizeZ:48,ignoreEntities:0b,powered:0b,showboundingbox:0b,integrity:1.0f}
data modify block ~8 ~24 ~114 name set from storage kbt:savestate_library definition.fast[1]
execute if score #ss_tile_load kbt.settings matches 1 run data merge block ~8 ~24 ~114 {mode:"LOAD"}
setblock ~7 ~24 ~114 minecraft:redstone_block
setblock ~7 ~24 ~114 minecraft:netherrack
setblock ~8 ~24 ~114 minecraft:netherrack
setblock ~8 ~24 ~8 minecraft:structure_block{mode:"SAVE",posX:16,posY:24,posZ:10,sizeX:48,sizeY:32,sizeZ:48,ignoreEntities:0b,powered:0b,showboundingbox:0b,integrity:1.0f}
data modify block ~8 ~24 ~8 name set from storage kbt:savestate_library definition.fast[2]
execute if score #ss_tile_load kbt.settings matches 1 run data merge block ~8 ~24 ~8 {mode:"LOAD"}
setblock ~7 ~24 ~8 minecraft:redstone_block
setblock ~7 ~24 ~8 minecraft:netherrack
setblock ~8 ~24 ~8 minecraft:netherrack
setblock ~8 ~24 ~114 minecraft:structure_block{mode:"SAVE",posX:16,posY:24,posZ:-48,sizeX:48,sizeY:32,sizeZ:48,ignoreEntities:0b,powered:0b,showboundingbox:0b,integrity:1.0f}
data modify block ~8 ~24 ~114 name set from storage kbt:savestate_library definition.fast[3]
execute if score #ss_tile_load kbt.settings matches 1 run data merge block ~8 ~24 ~114 {mode:"LOAD"}
setblock ~7 ~24 ~114 minecraft:redstone_block
setblock ~7 ~24 ~114 minecraft:netherrack
setblock ~8 ~24 ~114 minecraft:netherrack
setblock ~120 ~24 ~8 minecraft:structure_block{mode:"SAVE",posX:-48,posY:-24,posZ:10,sizeX:48,sizeY:48,sizeZ:48,ignoreEntities:0b,powered:0b,showboundingbox:0b,integrity:1.0f}
data modify block ~120 ~24 ~8 name set from storage kbt:savestate_library definition.fast[4]
execute if score #ss_tile_load kbt.settings matches 1 run data merge block ~120 ~24 ~8 {mode:"LOAD"}
setblock ~121 ~24 ~8 minecraft:redstone_block
setblock ~121 ~24 ~8 minecraft:netherrack
setblock ~120 ~24 ~8 minecraft:netherrack
setblock ~120 ~24 ~114 minecraft:structure_block{mode:"SAVE",posX:-48,posY:-24,posZ:-48,sizeX:48,sizeY:48,sizeZ:48,ignoreEntities:0b,powered:0b,showboundingbox:0b,integrity:1.0f}
data modify block ~120 ~24 ~114 name set from storage kbt:savestate_library definition.fast[5]
execute if score #ss_tile_load kbt.settings matches 1 run data merge block ~120 ~24 ~114 {mode:"LOAD"}
setblock ~121 ~24 ~114 minecraft:redstone_block
setblock ~121 ~24 ~114 minecraft:netherrack
setblock ~120 ~24 ~114 minecraft:netherrack
setblock ~120 ~24 ~8 minecraft:structure_block{mode:"SAVE",posX:-48,posY:24,posZ:10,sizeX:48,sizeY:32,sizeZ:48,ignoreEntities:0b,powered:0b,showboundingbox:0b,integrity:1.0f}
data modify block ~120 ~24 ~8 name set from storage kbt:savestate_library definition.fast[6]
execute if score #ss_tile_load kbt.settings matches 1 run data merge block ~120 ~24 ~8 {mode:"LOAD"}
setblock ~121 ~24 ~8 minecraft:redstone_block
setblock ~121 ~24 ~8 minecraft:netherrack
setblock ~120 ~24 ~8 minecraft:netherrack
setblock ~120 ~24 ~114 minecraft:structure_block{mode:"SAVE",posX:-48,posY:24,posZ:-48,sizeX:48,sizeY:32,sizeZ:48,ignoreEntities:0b,powered:0b,showboundingbox:0b,integrity:1.0f}
data modify block ~120 ~24 ~114 name set from storage kbt:savestate_library definition.fast[7]
execute if score #ss_tile_load kbt.settings matches 1 run data merge block ~120 ~24 ~114 {mode:"LOAD"}
setblock ~121 ~24 ~114 minecraft:redstone_block
setblock ~121 ~24 ~114 minecraft:netherrack
setblock ~120 ~24 ~114 minecraft:netherrack
