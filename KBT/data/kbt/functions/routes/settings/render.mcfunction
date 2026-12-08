execute unless score @s kbt.sat_menu matches 0..1 run scoreboard players set @s kbt.sat_menu 0
execute unless score @s kbt.rp_page matches 0..3 run scoreboard players set @s kbt.rp_page 0
execute unless score @s kbt.sat_menu matches 1 if score @s kbt.rp_page matches 0 run function kbt:routes/settings/pages/main/render
execute unless score @s kbt.sat_menu matches 1 if score @s kbt.rp_page matches 2 run function kbt:routes/settings/pages/scoreboard/render
execute unless score @s kbt.sat_menu matches 1 if score @s kbt.rp_page matches 3 run function kbt:routes/settings/pages/sound/render
execute unless score @s kbt.sat_menu matches 1 if score @s kbt.rp_page matches 1 run function kbt:routes/settings/pages/action_bar/render
scoreboard players operation @s kbt.rp_view = @s kbt.rp_page
scoreboard players set @s kbt.rp_layout 14
execute if score @s kbt.sat_menu matches 1 run function kbt:settings/saturation/menu/render
function kbt:settings/glint
scoreboard players set @s kbt.click_ui 1
