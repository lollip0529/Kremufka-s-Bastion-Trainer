function kbt:routes/lobby/buttons/check
execute if score #rl_menu_ok kbt.settings matches 1 run function kbt:movement/creator/button/open_menu
execute if score #rl_menu_ok kbt.settings matches 1 run function kbt:routes/creator/catalog/list
