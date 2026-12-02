function kbt:routes/lobby/buttons/check
execute if score #rl_menu_ok kbt.settings matches 1 run tag @s remove kbt.mv_create
execute if score #rl_menu_ok kbt.settings matches 1 run function kbt:routes/setup/open
