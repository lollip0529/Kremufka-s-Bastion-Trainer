function kbt:routes/lobby/buttons/open_menu
scoreboard players enable @s kbt.rc_menu
execute if score #led_sel_slot kbt.settings matches -1 run function kbt:routes/lobby/editor/act_saved
execute if score #led_sel_slot kbt.settings matches 0..1 run function kbt:routes/lobby/editor/act_draft
