execute if score #west_watch kbt.settings matches 1..2 in minecraft:the_nether run function kbt:arena/west/watch
execute unless data storage kbt:general_practice scenario{ready:1b} if score @s kbt.gp_timer matches 1..2 if score #run_type kbt.settings matches 0..3 if score cur_seed bastion.temp = cur_seed bastion.temp run function kbt:practice/scenario/adopt
scoreboard players set #gp_stay kbt.settings 0
execute if entity @s[gamemode=survival,predicate=kbt:in_nether,scores={kbt.run=1..2,kbt.gp_timer=1..2,kbt.hp=1..}] unless predicate kbt:on_fire unless score @s kbt.ss_select matches 1.. unless score #sh_booth kbt.settings matches 1.. unless score #sh_work kbt.settings matches 1 unless score #cs_job kbt.settings matches 1..2 if data storage kbt:general_practice scenario{ready:1b} run scoreboard players set #gp_stay kbt.settings 1
function kbt:practice/timer/abort
function kbt:practice/reset_player
execute in minecraft:the_nether at @s run function kbt:practice/extinguish
execute if data storage kbt:general_practice scenario{ready:1b} run scoreboard players set #gp_replay kbt.settings 1
function kbt:practice/start
# If generation has to wait or a start was cancelled, keep the usual lobby position.
execute if score #gp_stay kbt.settings matches 1 unless score @s kbt.run matches 1..2 in minecraft:the_nether run tp @s 21 129 29 0 0
scoreboard players set #gp_stay kbt.settings 0
