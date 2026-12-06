scoreboard players set #setting_delta kbt.settings 1
execute if data block ~ ~ ~ Items[{Count:1b,tag:{kbt_menu:1b,kbt_action:"rp_piglins"}}] run scoreboard players set #setting_delta kbt.settings -1
function kbt:settings/click
scoreboard players operation #rp_piglins kbt.settings += #setting_delta kbt.settings
execute if score #rp_piglins kbt.settings matches 3.. run scoreboard players set #rp_piglins kbt.settings 0
execute if score #rp_piglins kbt.settings matches ..-1 run scoreboard players set #rp_piglins kbt.settings 2
scoreboard players set #rb_pb_dirty kbt.settings 1
function kbt:routes/settings/render
execute as @a[distance=..8] run clear @s #kbt:menu_tokens{kbt_menu:1b}
