scoreboard players set @s kbt.run 2
execute if score #rp_active kbt.settings matches 1 if entity @s[tag=kbt.rp_runner] run function kbt:routes/timer/begin
execute if score @s kbt.gp_timer matches 1 run function kbt:practice/timer/begin
execute unless score #arena_pad kbt.settings matches 1..2 in minecraft:the_nether as @e[tag=bastion_mob,type=!minecraft:player,x=936,y=128,z=936,dx=127,dy=127,dz=127] run data merge entity @s {NoAI:0b,Silent:0b}
execute if score #arena_pad kbt.settings matches 1 in minecraft:the_nether as @e[tag=bastion_mob,type=!minecraft:player,x=1960,y=128,z=936,dx=127,dy=127,dz=127] run data merge entity @s {NoAI:0b,Silent:0b}
execute if score #arena_pad kbt.settings matches 2 in minecraft:the_nether as @e[tag=bastion_mob,type=!minecraft:player,x=1448,y=128,z=936,dx=127,dy=127,dz=127] run data merge entity @s {NoAI:0b,Silent:0b}
execute if score #rp_active kbt.settings matches 1 if entity @s[tag=kbt.rp_runner] if data storage kbt:route_practice route.start_items[0] in minecraft:the_nether run function kbt:routes/practice/items/release
execute if score #arena_built_floor kbt.settings matches 2 if entity @s[gamemode=survival] in minecraft:the_nether run function kbt:arena/buried/watch_players
