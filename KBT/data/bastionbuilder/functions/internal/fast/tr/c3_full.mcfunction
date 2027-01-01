execute if score #bb_clean_fixed kbt.settings matches 1 run function bastionbuilder:internal/fast/tr/restore_lava_012
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_slot_prev bastion.temp matches 2 run function bastionbuilder:internal/fast/tr/restore_lava_2
setblock ~ ~ ~1 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-1,name:"bastionbuilder:fast/tr/center_3"}
setblock ~ ~1 ~1 redstone_block
