setblock ~8 ~5 ~-7 chiseled_polished_blackstone
setblock ~8 ~5 ~-6 chiseled_polished_blackstone
setblock ~8 ~5 ~-5 chiseled_polished_blackstone
setblock ~8 ~6 ~-10 chiseled_polished_blackstone
setblock ~8 ~6 ~-8 chiseled_polished_blackstone
setblock ~8 ~8 ~-11 chiseled_polished_blackstone
setblock ~9 ~6 ~-8 chiseled_polished_blackstone
setblock ~9 ~6 ~-7 chiseled_polished_blackstone
setblock ~9 ~6 ~-6 chiseled_polished_blackstone
setblock ~9 ~7 ~-10 chiseled_polished_blackstone
setblock ~9 ~8 ~-11 chiseled_polished_blackstone
setblock ~10 ~7 ~-9 chiseled_polished_blackstone
setblock ~ ~ ~-12 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-3,integrity:0.01f,name:"bastionbuilder:fast/hs/sw/sw0_gr"}
execute store result block ~ ~ ~-12 seed long 1 run scoreboard players get #bb_slot_rng bastion.temp
setblock ~ ~1 ~-12 redstone_block
fill ~ ~ ~-12 ~ ~1 ~-12 air
