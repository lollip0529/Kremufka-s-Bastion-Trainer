execute as @a[scores={kbt.rp_action=1}] at @s run function kbt:routes/practice/restart
execute as @a[scores={kbt.rp_action=2}] at @s run function kbt:routes/practice/return_lobby
execute as @a[scores={kbt.rp_action=3}] at @s run function kbt:routes/practice/phase/loop/toggle
execute as @a[scores={kbt.rp_action=4}] run function kbt:routes/practice/phase/stats/show
execute as @a[scores={kbt.rp_action=5..6}] at @s run function kbt:routes/practice/phase/navigation/request
execute as @a[scores={kbt.rp_action=7}] at @s run function kbt:movement/specific/loop/toggle
execute as @a[scores={kbt.rp_action=8}] at @s run function kbt:movement/playlists/loop/toggle
execute as @a[scores={kbt.rp_action=9}] at @s run function kbt:routes/practice/inv/sort/begin
execute as @a[scores={kbt.rp_action=10}] at @s run function kbt:routes/practice/inv/sort/save
execute as @a[scores={kbt.rp_action=11}] at @s run function kbt:routes/practice/inv/sort/cancel
execute as @a[scores={kbt.rp_action=12}] at @s run function kbt:routes/practice/inv/sort/reset
