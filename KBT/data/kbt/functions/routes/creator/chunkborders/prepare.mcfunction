scoreboard players set #mv_bounds kbt.settings 1
scoreboard players set #mv_dx kbt.settings -90000
scoreboard players set #mv_dy kbt.settings 0
scoreboard players set #mv_dz kbt.settings -90000
execute if score #cb_variant kbt.settings matches 2..3 run scoreboard players set #mv_dz kbt.settings -80000
execute if score #cb_variant kbt.settings matches 3 run scoreboard players set #mv_dx kbt.settings -80000
execute if score #cb_variant kbt.settings matches 4..5 run scoreboard players set #mv_dx kbt.settings -10000
execute if score #cb_variant kbt.settings matches 4 run scoreboard players set #mv_dz kbt.settings -10000
execute if score #cb_variant kbt.settings matches 5 run scoreboard players set #mv_dz kbt.settings 0
execute store result score #mv_ax kbt.settings run data get storage kbt:routes draft.anchor.pos[0] 10000
execute store result score #mv_ay kbt.settings run data get storage kbt:routes draft.anchor.pos[1] 10000
execute store result score #mv_az kbt.settings run data get storage kbt:routes draft.anchor.pos[2] 10000
function kbt:routes/creator/move/prepare_batch
execute if score #mv_bounds kbt.settings matches 1 run function kbt:routes/creator/chunkborders/prepare_candidate
execute unless score #mv_bounds kbt.settings matches 1 run tellraw @s {"text":"Fix Chunkborders was stopped because an object would leave the arena.","color":"yellow"}
data remove storage kbt:route_move batch
