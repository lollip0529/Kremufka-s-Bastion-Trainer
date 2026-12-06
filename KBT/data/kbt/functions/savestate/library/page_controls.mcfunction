scoreboard players operation #ss_display_page kbt.settings = @s kbt.ss_page
scoreboard players add #ss_display_page kbt.settings 1
scoreboard players operation #ss_display_pages kbt.settings = #ss_last kbt.settings
scoreboard players add #ss_display_pages kbt.settings 1
data modify storage kbt:pagination arrows.previous set value '{"text":"[←] ","color":"dark_gray"}'
execute if score @s kbt.ss_page matches 1.. run data modify storage kbt:pagination arrows.previous set value '{"text":"[←] ","color":"gold","clickEvent":{"action":"run_command","value":"/trigger kbt.ss_menu set 64"}}'
data modify storage kbt:pagination arrows.next set value '{"text":" [→]","color":"dark_gray"}'
execute if score @s kbt.ss_page < #ss_last kbt.settings run data modify storage kbt:pagination arrows.next set value '{"text":" [→]","color":"gold","clickEvent":{"action":"run_command","value":"/trigger kbt.ss_menu set 65"}}'
tellraw @s [{"storage":"kbt:pagination","nbt":"arrows.previous","interpret":true},{"text":"Page ","color":"yellow"},{"score":{"name":"#ss_display_page","objective":"kbt.settings"},"color":"yellow"},{"text":" / ","color":"yellow"},{"score":{"name":"#ss_display_pages","objective":"kbt.settings"},"color":"yellow"},{"storage":"kbt:pagination","nbt":"arrows.next","interpret":true}]
