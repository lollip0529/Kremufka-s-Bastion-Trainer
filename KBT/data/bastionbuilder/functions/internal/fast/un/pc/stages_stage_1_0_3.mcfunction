setblock ~5 ~1 ~-7 air
fill ~ ~ ~-11 ~7 ~6 ~ blackstone replace gilded_blackstone
setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-11,integrity:0.01f,name:"bastionbuilder:fast/un/pg/stages_stage_1_0_3"}
function bastionbuilder:internal/fast/seed_sb
setblock ~ ~1 ~ redstone_block
fill ~ ~ ~ ~ ~1 ~ polished_blackstone_bricks
execute positioned ~5 ~1 ~-7 run function bastionbuilder:internal/place/blocks/gold
execute positioned ~1 ~2 ~-3 run function bastionbuilder:internal/place/mobs/piglin
