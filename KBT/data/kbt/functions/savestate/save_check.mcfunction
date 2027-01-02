execute unless score #arena_pad kbt.settings matches 1..2 store result score #ss_count kbt.settings run execute if entity @e[type=!minecraft:player,x=936,y=128,z=936,dx=127,dy=127,dz=127]
execute if score #arena_pad kbt.settings matches 1 store result score #ss_count kbt.settings run execute if entity @e[type=!minecraft:player,x=1960,y=128,z=936,dx=127,dy=127,dz=127]
execute if score #arena_pad kbt.settings matches 2 store result score #ss_count kbt.settings run execute if entity @e[type=!minecraft:player,x=1448,y=128,z=936,dx=127,dy=127,dz=127]
execute if score #ss_count kbt.settings matches 257.. run tellraw @s {"text":"Savestate: too many entities (maximum 256) Clear loose drops and try again Previous save kept","color":"red"}
execute if score #ss_count kbt.settings matches ..256 run function kbt:savestate/save_ready
