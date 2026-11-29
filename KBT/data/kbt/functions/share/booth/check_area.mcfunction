scoreboard players set #sh_air kbt.settings 0
execute in minecraft:the_nether store result score #sh_air kbt.settings run fill 998 225 -1105 1006 232 -1097 minecraft:structure_void replace minecraft:air
execute in minecraft:the_nether if score #sh_air kbt.settings matches 1.. run fill 998 225 -1105 1006 232 -1097 minecraft:air replace minecraft:structure_void
execute if score #sh_booth kbt.settings matches 1.. if score #sh_air kbt.settings matches 648 as @a[tag=kbt.share_user,limit=1] run function kbt:share/booth/build
execute if score #sh_booth kbt.settings matches 1.. unless score #sh_active kbt.settings matches 1 run tellraw @a[tag=kbt.share_user] [{"text":"Sharing area is occupied ","color":"red"},{"text":"[Reset sharing area]","color":"yellow","clickEvent":{"action":"run_command","value":"/trigger kbt.share set 4"},"hoverEvent":{"action":"show_text","contents":{"text":"Clear blocks in the temporary import/export booth (Nether 998..1006, 225..232, -1105..-1097) Saved routes and files are kept"}}}]
execute unless score #sh_active kbt.settings matches 1 as @a[tag=kbt.share_user] run function kbt:share/booth/close
