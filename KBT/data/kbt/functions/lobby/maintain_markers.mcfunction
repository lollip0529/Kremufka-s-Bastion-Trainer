execute positioned 997.5 131.0 -999.5 if entity @a[distance=..32] unless entity @e[type=minecraft:armor_stand,tag=kbt.mv_playlist_label,distance=..0.1] run function kbt:markers/movement_playlist
execute positioned 1003.5 131.0 -999.5 if entity @a[distance=..32] unless entity @e[type=minecraft:armor_stand,tag=kbt.jump_practice_label,distance=..0.1] run function kbt:markers/jump_practice
execute positioned -999.5 131.0 -1002.5 if entity @a[distance=..32] unless entity @e[type=minecraft:armor_stand,tag=kbt.misc_back_label,distance=..0.1] run function kbt:markers/misc_back
execute positioned -999.5 131.0 -996.5 if entity @a[distance=..32] unless entity @e[type=minecraft:armor_stand,tag=kbt.misc_gold_block_label,distance=..0.1] run function kbt:markers/misc_gold_block_practice
execute positioned 21.5 131 26.5 if entity @a[distance=..32] unless entity @e[type=minecraft:armor_stand,tag=kbt.gold_block_practice,tag=kbt.misc_practice,distance=..0.1] run function kbt:markers/gold_block_practice
function kbt:ui/gradients/migrate
function kbt:ui/gradients/upgrade_palette
