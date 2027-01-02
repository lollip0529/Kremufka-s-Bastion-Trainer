execute positioned 997.5 131.0 -999.5 if entity @a[distance=..32] unless entity @e[type=minecraft:armor_stand,tag=kbt.mv_playlist_label,distance=..0.1] run function kbt:markers/movement_playlist
execute positioned 1003.5 131.0 -999.5 if entity @a[distance=..32] unless entity @e[type=minecraft:armor_stand,tag=kbt.jump_practice_label,distance=..0.1] run function kbt:markers/jump_practice
execute positioned -999.5 131.0 -1002.5 if entity @a[distance=..32] unless entity @e[type=minecraft:armor_stand,tag=kbt.misc_back_label,distance=..0.1] run function kbt:markers/misc_back
execute positioned -999.5 131.0 -996.5 if entity @a[distance=..32] unless entity @e[type=minecraft:armor_stand,tag=kbt.misc_gold_block_label,distance=..0.1] run function kbt:markers/misc_gold_block_practice
execute positioned 21.5 131 26.5 if entity @a[distance=..32] unless entity @e[type=minecraft:armor_stand,tag=kbt.gold_block_practice,tag=kbt.misc_practice,distance=..0.1] run function kbt:markers/gold_block_practice
# Leave marker repairs active while the lobby labels are out of view.
execute store result score #label_viewers kbt.settings if entity @a
execute as @a[gamemode=survival,scores={kbt.gp_timer=1..2,kbt.run=1..2},x=936,y=128,z=936,dx=1151,dy=127,dz=127] run scoreboard players remove #label_viewers kbt.settings 1
execute if score #label_viewers kbt.settings matches 1.. run function kbt:ui/gradients/migrate
execute if score #label_viewers kbt.settings matches 1.. run function kbt:ui/gradients/upgrade_palette
