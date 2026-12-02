execute unless data storage kbt:route_move session.choice.element.pos[2] if data storage kbt:routes draft.start.pos[2] run data modify storage kbt:route_move session.choice.element set from storage kbt:routes draft.start
execute unless data storage kbt:route_move session.choice.element.pos[2] if data storage kbt:routes draft.finish.pos[2] run data modify storage kbt:route_move session.choice.element set from storage kbt:routes draft.finish
execute unless data storage kbt:route_move session.choice.element.pos[2] if data storage kbt:routes draft.stages[].elements[0] run data modify storage kbt:route_move session.choice.element set from storage kbt:routes draft.stages[].elements[0]
execute unless data storage kbt:route_move session.choice.element.pos[2] run tellraw @s {"text":"There are no objects to move yet.","color":"yellow"}
execute if data storage kbt:route_move session.choice.element.pos[2] run data modify storage kbt:route_move session.all set value 1b
execute if data storage kbt:route_move session{all:1b} run data remove storage kbt:route_edit selection
execute if data storage kbt:route_move session{all:1b} run scoreboard players set #rc_show_all kbt.settings 1
execute if data storage kbt:route_move session{all:1b} run function kbt:routes/creator/move/menu
