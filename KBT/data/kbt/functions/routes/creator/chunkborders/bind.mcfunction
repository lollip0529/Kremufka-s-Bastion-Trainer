function kbt:arena/invalidate
data modify storage kbt:route_practice chunkborders_pending set value 1b
data remove storage kbt:share arena
execute if data storage kbt:route_practice candidate.recipe run data modify storage kbt:share arena set from storage kbt:route_practice candidate.recipe
execute if data storage kbt:share arena run data modify storage kbt:share arena.bastion_shift set value 1b
execute if data storage kbt:share arena{bastion:0} run data modify storage kbt:share arena.bridge_z_shift set value 1b
execute if data storage kbt:share arena{bastion:0} run data modify storage kbt:share arena.bridge_x_shift set value 1b
execute if data storage kbt:share arena{bastion:1} run data modify storage kbt:share arena.treasure_shift set value 1b
execute if data storage kbt:share arena{bastion:3} run data modify storage kbt:share arena.stables_shift set value 1b
scoreboard players set #rp_request kbt.settings 1
scoreboard players set #rp_restart kbt.settings 0
function kbt:routes/practice/check_layout
execute unless score #rp_job kbt.settings matches 1 run function kbt:routes/creator/chunkborders/failed
