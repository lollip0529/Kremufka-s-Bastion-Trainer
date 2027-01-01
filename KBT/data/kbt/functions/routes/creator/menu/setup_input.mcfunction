execute as @a[scores={kbt.creator=1,kbt.rc_menu=135}] run function kbt:routes/creator/move/select
execute as @a[scores={kbt.creator=1,kbt.rc_menu=136}] run function kbt:routes/creator/gold/select
execute as @a[scores={kbt.creator=1,kbt.rc_menu=137}] at @s run function kbt:routes/creator/layout_check/open
execute as @a[scores={kbt.creator=1,kbt.rc_menu=133}] at @s run function kbt:routes/creator/generation/open
execute as @a[scores={kbt.creator=1,kbt.rc_menu=144}] run function kbt:routes/creator/ranks/open
execute as @a[scores={kbt.creator=1,kbt.rc_menu=145}] at @s run function kbt:routes/creator/aggro/guarded_menu
execute as @a[scores={kbt.creator=1,kbt.rc_menu=146}] run function kbt:routes/creator/aggro/calm_all
execute as @a[scores={kbt.creator=1,kbt.rc_menu=147}] run function kbt:routes/creator/savestate/open
execute as @a[scores={kbt.creator=1,kbt.rc_menu=148}] run function kbt:routes/creator/inv/edit
execute as @a[scores={kbt.creator=1,kbt.rc_menu=149}] run function kbt:routes/creator/inv/save
execute as @a[scores={kbt.creator=1,kbt.rc_menu=150}] run function kbt:routes/creator/inv/clear
execute as @a[scores={kbt.creator=1,kbt.rc_menu=151..162}] at @s run function kbt:routes/creator/savestate/pick
execute as @a[scores={kbt.creator=1,kbt.rc_menu=163}] run function kbt:routes/creator/inv/cancel
