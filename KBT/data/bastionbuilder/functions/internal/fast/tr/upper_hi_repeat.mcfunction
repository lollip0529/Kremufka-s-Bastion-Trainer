scoreboard players operation #bb_ov_rng bastion.temp = #bb_tr_hi_end bastion.temp
scoreboard players operation #bb_holes bastion.temp = #bb_tr_hi_mask bastion.temp
execute if score #bb_holes bastion.temp matches 2048.. run setblock ~1 ~54 ~-29 air
execute if score #bb_holes bastion.temp matches ..2047 run setblock ~1 ~54 ~-29 gold_block
execute if score #bb_holes bastion.temp matches 2048.. run scoreboard players remove #bb_holes bastion.temp 2048
execute if score #bb_holes bastion.temp matches 1024.. run setblock ~1 ~60 ~-29 air
execute if score #bb_holes bastion.temp matches ..1023 run setblock ~1 ~60 ~-29 gold_block
execute if score #bb_holes bastion.temp matches 1024.. run scoreboard players remove #bb_holes bastion.temp 1024
execute if score #bb_holes bastion.temp matches 512.. run setblock ~4 ~57 ~-29 air
execute if score #bb_holes bastion.temp matches ..511 run setblock ~4 ~57 ~-29 gold_block
execute if score #bb_holes bastion.temp matches 512.. run scoreboard players remove #bb_holes bastion.temp 512
execute if score #bb_holes bastion.temp matches 256.. run setblock ~4 ~60 ~-29 air
execute if score #bb_holes bastion.temp matches ..255 run setblock ~4 ~60 ~-29 gold_block
execute if score #bb_holes bastion.temp matches 256.. run scoreboard players remove #bb_holes bastion.temp 256
execute if score #bb_holes bastion.temp matches 128.. run setblock ~5 ~60 ~-29 air
execute if score #bb_holes bastion.temp matches ..127 run setblock ~5 ~60 ~-29 gold_block
execute if score #bb_holes bastion.temp matches 128.. run scoreboard players remove #bb_holes bastion.temp 128
execute if score #bb_holes bastion.temp matches 64.. run setblock ~8 ~57 ~-29 air
execute if score #bb_holes bastion.temp matches ..63 run setblock ~8 ~57 ~-29 gold_block
execute if score #bb_holes bastion.temp matches 64.. run scoreboard players remove #bb_holes bastion.temp 64
execute if score #bb_holes bastion.temp matches 32.. run setblock ~15 ~55 ~-27 air
execute if score #bb_holes bastion.temp matches ..31 run setblock ~15 ~55 ~-27 gold_block
execute if score #bb_holes bastion.temp matches 32.. run scoreboard players remove #bb_holes bastion.temp 32
execute if score #bb_holes bastion.temp matches 16.. run setblock ~15 ~61 ~-27 air
execute if score #bb_holes bastion.temp matches ..15 run setblock ~15 ~61 ~-27 gold_block
execute if score #bb_holes bastion.temp matches 16.. run scoreboard players remove #bb_holes bastion.temp 16
execute if score #bb_holes bastion.temp matches 8.. run setblock ~18 ~58 ~-27 air
execute if score #bb_holes bastion.temp matches ..7 run setblock ~18 ~58 ~-27 gold_block
execute if score #bb_holes bastion.temp matches 8.. run scoreboard players remove #bb_holes bastion.temp 8
execute if score #bb_holes bastion.temp matches 4.. run setblock ~18 ~61 ~-27 air
execute if score #bb_holes bastion.temp matches ..3 run setblock ~18 ~61 ~-27 gold_block
execute if score #bb_holes bastion.temp matches 4.. run scoreboard players remove #bb_holes bastion.temp 4
execute if score #bb_holes bastion.temp matches 2.. run setblock ~19 ~61 ~-27 air
execute if score #bb_holes bastion.temp matches ..1 run setblock ~19 ~61 ~-27 gold_block
execute if score #bb_holes bastion.temp matches 2.. run scoreboard players remove #bb_holes bastion.temp 2
execute if score #bb_holes bastion.temp matches 1.. run setblock ~22 ~58 ~-27 air
execute if score #bb_holes bastion.temp matches ..0 run setblock ~22 ~58 ~-27 gold_block
