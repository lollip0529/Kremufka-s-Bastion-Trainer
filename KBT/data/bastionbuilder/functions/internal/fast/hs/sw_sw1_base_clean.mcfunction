setblock ~3 ~8 ~-8 gold_block
setblock ~3 ~8 ~-7 gold_block
setblock ~3 ~9 ~-8 gold_block
setblock ~3 ~9 ~-7 gold_block
setblock ~3 ~12 ~-9 gold_block
setblock ~5 ~17 ~-14 gold_block
setblock ~10 ~4 ~-10 gold_block
setblock ~10 ~4 ~-8 gold_block
setblock ~11 ~4 ~-11 gold_block
setblock ~11 ~4 ~-9 gold_block
setblock ~12 ~4 ~-11 gold_block
setblock ~12 ~4 ~-10 gold_block
function bastionbuilder:internal/fast/slot_seeds
execute if score #bb_keep_slot bastion.temp matches 0 run function bastionbuilder:internal/fast/hs/sw_sw1_restore
