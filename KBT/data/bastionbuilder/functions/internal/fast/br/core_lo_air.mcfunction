setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-16,integrity:0.0001f,name:"bastionbuilder:fast/br/core_lo_ov1"}
function bastionbuilder:internal/fast/seed_sb
scoreboard players operation #bb_br_lo_1 bastion.temp = #bb_ov_rng bastion.temp
setblock ~ ~1 ~ redstone_block
fill ~ ~ ~ ~ ~1 ~ blackstone
