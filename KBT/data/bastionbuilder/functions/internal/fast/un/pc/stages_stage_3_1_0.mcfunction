setblock ~1 ~1 ~2 air
fill ~1 ~ ~2 ~9 ~1 ~6 blackstone replace gilded_blackstone
setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",posX:1,posY:0,posZ:2,integrity:0.01f,name:"bastionbuilder:fast/un/pg/stages_stage_3_1_0"}
function bastionbuilder:internal/fast/seed_sb
setblock ~ ~1 ~ redstone_block
fill ~ ~ ~ ~ ~1 ~ polished_blackstone_bricks
execute positioned ~1 ~1 ~2 run function bastionbuilder:internal/place/blocks/gold
