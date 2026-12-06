execute unless score @s kbt.click_ui matches 1 run function kbt:routes/settings/render
scoreboard players set #sat_menu_open kbt.settings 0
execute if score @s kbt.sat_menu matches 1 run scoreboard players set #sat_menu_open kbt.settings 1
execute if score #sat_menu_open kbt.settings matches 1 run function kbt:settings/saturation/menu/poll
execute if score #sat_menu_open kbt.settings matches 0 run function kbt:routes/settings/poll_pages
