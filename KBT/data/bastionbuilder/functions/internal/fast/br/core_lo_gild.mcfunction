scoreboard players operation #bb_br_lo_start bastion.temp = #bb_ov_rng bastion.temp
setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-16,integrity:0.01f,name:"bastionbuilder:fast/br/core_lo_ov0"}
function bastionbuilder:internal/fast/seed_sb
scoreboard players operation #bb_br_lo_0 bastion.temp = #bb_ov_rng bastion.temp
setblock ~ ~1 ~ redstone_block
fill ~ ~ ~ ~ ~1 ~ air
# Lava-fix cleanup replaces these three blocks with blackstone.
scoreboard players set #bb_br_lo_mask bastion.temp 0
execute if block ~4 ~31 ~22 gilded_blackstone run scoreboard players add #bb_br_lo_mask bastion.temp 4
execute if block ~5 ~31 ~22 gilded_blackstone run scoreboard players add #bb_br_lo_mask bastion.temp 2
execute if block ~14 ~24 ~15 gilded_blackstone run scoreboard players add #bb_br_lo_mask bastion.temp 1
function bastionbuilder:internal/fast/br/core_lo_air
function bastionbuilder:internal/fast/br/core_lo_check
