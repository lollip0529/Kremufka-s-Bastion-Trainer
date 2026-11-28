fill ~3 ~1 ~7 ~8 ~4 ~7 blackstone replace gilded_blackstone
setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",posX:3,posY:1,posZ:7,integrity:0.01f,name:"bastionbuilder:fast/un/pg/stages_stage_0_1_0"}
function bastionbuilder:internal/fast/seed_sb
setblock ~ ~1 ~ redstone_block
fill ~ ~ ~ ~ ~1 ~ polished_blackstone_bricks
execute positioned ~4 ~4 ~1 run function bastionbuilder:internal/place/mobs/piglin
