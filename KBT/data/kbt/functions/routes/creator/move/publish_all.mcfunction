data modify storage kbt:route_move point set from storage kbt:route_move session.choice.element
function kbt:routes/creator/move/translate
data modify storage kbt:route_move candidate set from storage kbt:route_move point
data modify storage kbt:route_move batch.draft set from storage kbt:routes draft
data modify storage kbt:route_move batch.draft.stages set from storage kbt:route_move batch.stages
execute if data storage kbt:route_move batch.start run data modify storage kbt:route_move batch.draft.start set from storage kbt:route_move batch.start
execute if data storage kbt:route_move batch.finish run data modify storage kbt:route_move batch.draft.finish set from storage kbt:route_move batch.finish
scoreboard players set #mv_kind kbt.settings 3
scoreboard players operation #mv_show_all kbt.settings = #rc_show_all kbt.settings
execute if score #mv_bounds kbt.settings matches 1 run function kbt:routes/creator/move/publish
