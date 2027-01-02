scoreboard players set #ss_rock kbt.settings 1
execute positioned ~ ~80 ~ if entity @e[type=!minecraft:player,dx=127,dy=47,dz=127] run scoreboard players set #ss_rock kbt.settings 0
execute positioned ~ ~ ~ if entity @e[type=!minecraft:player,dx=23,dy=79,dz=127] run scoreboard players set #ss_rock kbt.settings 0
execute positioned ~120 ~ ~ if entity @e[type=!minecraft:player,dx=7,dy=79,dz=127] run scoreboard players set #ss_rock kbt.settings 0
execute positioned ~24 ~ ~ if entity @e[type=!minecraft:player,dx=95,dy=79,dz=17] run scoreboard players set #ss_rock kbt.settings 0
execute positioned ~24 ~ ~114 if entity @e[type=!minecraft:player,dx=95,dy=79,dz=13] run scoreboard players set #ss_rock kbt.settings 0
execute if score #ss_rock kbt.settings matches 1 as @e[type=!minecraft:player,dx=127,dy=127,dz=127] run function kbt:savestate/buried/check_entity
execute if score #ss_rock kbt.settings matches 1 run function kbt:savestate/buried/shell
