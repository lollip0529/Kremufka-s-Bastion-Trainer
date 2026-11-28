scoreboard players set #bb_cur_var bastion.temp 0
execute unless score #bb_clean kbt.settings matches 1 run function bastionbuilder:internal/fast/br/ramp_r0_base_full
execute if score #bb_clean kbt.settings matches 1 unless score #bb_slot_prev bastion.temp matches 0 run function bastionbuilder:internal/fast/br/ramp_r0_base_full
execute if score #bb_clean kbt.settings matches 1 if score #bb_slot_prev bastion.temp matches 0 run function bastionbuilder:internal/fast/br/ramp_r0_base_clean
execute unless score #run_floor kbt.settings matches 2 if score #bb_inplace kbt.settings matches 1 if score #bb_slot_prev bastion.temp matches 1 run function bastionbuilder:internal/fast/br/ramp_r0_clear_plate
setblock ~ ~1 ~6 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-1,posZ:-6,integrity:0.01f,name:"bastionbuilder:fast/br/ramp/r0_ov0"}
execute positioned ~ ~1 ~6 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~2 ~6 redstone_block
fill ~ ~1 ~6 ~ ~2 ~6 air
setblock ~ ~1 ~6 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-1,posZ:-6,integrity:0.0001f,name:"bastionbuilder:fast/br/ramp/r0_ov1"}
execute positioned ~ ~1 ~6 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~2 ~6 redstone_block
fill ~ ~1 ~6 ~ ~2 ~6 air
scoreboard players add current bastion.rng 5
function bastionbuilder:internal/extensions/bridge/ramparts/rampart_0/rot_0
