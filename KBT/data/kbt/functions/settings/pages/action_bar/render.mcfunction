data remove block ~ ~ ~ Items[{tag:{kbt_menu:1b}}]
replaceitem block ~ ~ ~ container.4 minecraft:compass{kbt_menu:1b,kbt_action:"actionbar_title",display:{Name:'{"text":"Action Bar","color":"yellow","bold":true,"italic":false}'}} 1
function kbt:settings/pages/navigation
function kbt:settings/info/rows/action_bar
data modify block ~ ~ ~ Items[{tag:{kbt_menu:1b,kbt_action:"gold_display"}}].Slot set value 14b
scoreboard players operation @s kbt.gdisplay = #gold_display kbt.settings
function kbt:settings/action_bar/render_timer
