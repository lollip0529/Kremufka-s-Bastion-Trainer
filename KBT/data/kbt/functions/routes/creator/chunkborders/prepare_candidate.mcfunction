data modify storage kbt:route_practice candidate set from storage kbt:routes draft
data modify storage kbt:route_practice candidate.start set from storage kbt:route_move batch.start
data modify storage kbt:route_practice candidate.finish set from storage kbt:route_move batch.finish
data modify storage kbt:route_practice candidate.stages set from storage kbt:route_move batch.stages
data remove storage kbt:route_practice candidate.visuals
function kbt:routes/practice/mobs/capture
execute if data storage kbt:route_mobs captured[0] run data modify storage kbt:route_practice candidate.mobs set from storage kbt:route_mobs captured
execute if data storage kbt:route_practice candidate.mobs[0] run function kbt:routes/creator/chunkborders/prepare_mobs
function kbt:routes/practice/validate/start
execute store result score #cb_type kbt.settings run data get storage kbt:route_practice candidate.bastion
execute unless score #cb_type kbt.settings = #arena_type kbt.settings run tellraw @s {"text":"The loaded bastion does not match this route. Reopen the saved route or trial first.","color":"yellow"}
execute unless score #cb_type kbt.settings = #arena_type kbt.settings run scoreboard players set #rc_save_valid kbt.settings 0
execute if score #rc_save_valid kbt.settings matches 1 run data modify storage kbt:route_practice candidate.ready set value 1b
execute if score #mv_bounds kbt.settings matches 1 if score #rc_save_valid kbt.settings matches 1 run function kbt:routes/creator/chunkborders/shift_and_bind
