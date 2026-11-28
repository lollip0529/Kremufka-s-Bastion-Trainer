fill ~4 ~ ~-2 ~6 ~ ~ blackstone replace gilded_blackstone
setblock ~ ~ ~-6 structure_block{mode:"LOAD",rotation:"NONE",posX:4,posY:0,posZ:4,integrity:0.01f,name:"bastionbuilder:fast/un/pg/fillers_stage_0_3"}
execute positioned ~ ~ ~-6 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~1 ~-6 redstone_block
fill ~ ~ ~-6 ~ ~1 ~-6 polished_blackstone_bricks
