execute if block ~ ~ ~ minecraft:netherrack run tag @s add kbt.fort_top
execute if block ~ ~-1 ~ minecraft:netherrack run tag @s add kbt.fort_power
setblock ~ ~ ~ minecraft:structure_block{mode:"LOAD",name:"kbt:fortpie",posX:0,posY:-48,posZ:0,rotation:"NONE",mirror:"NONE",ignoreEntities:0b}
setblock ~ ~-1 ~ minecraft:redstone_block
# The first redstone pulse has already loaded the room and populated its dimensions.
function kbt:fortpie/load_here
execute if block ~ ~ ~ minecraft:structure_block{name:"kbt:fortpie"} run function kbt:fortpie/finish_here
