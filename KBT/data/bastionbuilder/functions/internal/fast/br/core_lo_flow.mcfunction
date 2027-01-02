# Restore the original lava levels and clear buried air spaces around the flow.
setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-16,name:"bastionbuilder:fast/br/core_lo_flow"}
setblock ~ ~1 ~ redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~26 ~12 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-26,posZ:-28,name:"bastionbuilder:fast/br/core_lo_ba"}
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~27 ~12 redstone_block
