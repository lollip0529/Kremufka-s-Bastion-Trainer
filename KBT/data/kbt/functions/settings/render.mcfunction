execute unless score @s kbt.sat_menu matches 0..1 run scoreboard players set @s kbt.sat_menu 0
execute unless score @s kbt.page matches 0..6 run scoreboard players set @s kbt.page 0
execute if score @s kbt.page matches 4 unless score #gp_bastion kbt.settings matches 3 run scoreboard players set @s kbt.page 1
execute unless score @s kbt.sat_menu matches 1 if score @s kbt.page matches 0 run function kbt:settings/pages/main/render
execute unless score @s kbt.sat_menu matches 1 if score @s kbt.page matches 1 run function kbt:settings/pages/bastion/render

execute unless score @s kbt.sat_menu matches 1 if score @s kbt.page matches 2 run function kbt:settings/pages/debug/render
execute unless score @s kbt.sat_menu matches 1 if score @s kbt.page matches 3 run function kbt:settings/pages/scoreboard/render
execute unless score @s kbt.sat_menu matches 1 if score @s kbt.page matches 4 run function kbt:settings/pages/stables/render
execute unless score @s kbt.sat_menu matches 1 if score @s kbt.page matches 5 run function kbt:settings/pages/mobs/render
execute unless score @s kbt.sat_menu matches 1 if score @s kbt.page matches 6 run function kbt:settings/pages/action_bar/render
function kbt:settings/glint
execute if score @s kbt.sat_menu matches 1 run function kbt:settings/saturation/menu/render
scoreboard players set @s kbt.click_ui 1
