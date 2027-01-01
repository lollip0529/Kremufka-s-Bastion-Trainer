data merge block ~3 ~13 ~6 {Items:[],LootTable:"minecraft:chests/bastion_other"}
function bastionbuilder:internal/fast/slot_seeds
execute if score #bb_keep_slot bastion.temp matches 0 run function bastionbuilder:internal/fast/un/ramp_r1_restore
