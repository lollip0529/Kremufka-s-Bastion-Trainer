scoreboard players set #ss_n kbt.settings 0
# Counting path matches avoids formatting the full mob list for command feedback.
execute if score #ss_action kbt.settings matches 0 store result score #ss_n kbt.settings run execute if data storage kbt:savestate draft.entities[]
execute unless score #ss_action kbt.settings matches 0 store result score #ss_n kbt.settings run execute if data storage kbt:savestate current.entities[]
# A route imported from another pad keeps the position supplied by the structure.
scoreboard players set #ss_local_pos kbt.settings 1
execute unless score #arena_pad kbt.settings matches 1 if data storage kbt:savestate current{pad:1b} run scoreboard players set #ss_local_pos kbt.settings 0
execute unless score #arena_pad kbt.settings matches 2 if data storage kbt:savestate current{pad:2b} run scoreboard players set #ss_local_pos kbt.settings 0
execute if score #ss_action kbt.settings matches 1 run tag @e[dx=127,dy=127,dz=127,tag=kbt.ss_keep] remove kbt.ss_keep
execute if score #ss_n kbt.settings matches 1.. run function kbt:savestate/entities_buckets/b0
execute if score #ss_n kbt.settings matches 33.. run function kbt:savestate/entities_buckets/b1
execute if score #ss_n kbt.settings matches 65.. run function kbt:savestate/entities_buckets/b2
execute if score #ss_n kbt.settings matches 97.. run function kbt:savestate/entities_buckets/b3
execute if score #ss_n kbt.settings matches 129.. run function kbt:savestate/entities_buckets/b4
execute if score #ss_n kbt.settings matches 161.. run function kbt:savestate/entities_buckets/b5
execute if score #ss_n kbt.settings matches 193.. run function kbt:savestate/entities_buckets/b6
execute if score #ss_n kbt.settings matches 225.. run function kbt:savestate/entities_buckets/b7
data remove storage kbt:savestate patch
