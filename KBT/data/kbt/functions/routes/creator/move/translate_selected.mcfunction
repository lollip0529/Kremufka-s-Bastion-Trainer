scoreboard players set #mv_bounds kbt.settings 1
scoreboard players set #mv_has_delta kbt.settings 1
execute if score #mv_dx kbt.settings matches 0 if score #mv_dy kbt.settings matches 0 if score #mv_dz kbt.settings matches 0 run scoreboard players set #mv_has_delta kbt.settings 0
execute store result score #mv_ax kbt.settings run data get storage kbt:routes draft.anchor.pos[0] 10000
execute store result score #mv_ay kbt.settings run data get storage kbt:routes draft.anchor.pos[1] 10000
execute store result score #mv_az kbt.settings run data get storage kbt:routes draft.anchor.pos[2] 10000
execute if score #mv_has_delta kbt.settings matches 1 unless data storage kbt:route_move session{all:1b} run function kbt:routes/creator/move/translate_single
execute if score #mv_has_delta kbt.settings matches 1 if data storage kbt:route_move session{all:1b} run function kbt:routes/creator/move/translate_all
execute unless score #mv_bounds kbt.settings matches 1 run tellraw @s {"text":"That move would take an object outside the bastion arena.","color":"yellow"}
execute if data storage kbt:route_move session run function kbt:routes/creator/move/menu
