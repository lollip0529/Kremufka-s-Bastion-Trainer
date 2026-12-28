data remove block ~ ~ ~ Items[{tag:{kbt_menu:1b}}]
replaceitem block ~ ~ ~ container.4 minecraft:compass{kbt_menu:1b,kbt_action:"rp_actionbar_title",kbt_layout:2b,display:{Name:'{"text":"Action Bar","color":"yellow","bold":true,"italic":false}'}} 1
function kbt:routes/settings/pages/navigation
execute if score #rp_steps_left kbt.settings matches 1 run replaceitem block ~ ~ ~ container.14 minecraft:paper{kbt_menu:1b,kbt_action:"rp_steps_left",display:{Name:'{"text":"Steps Left","color":"yellow","bold":true,"italic":false}',Lore:['{"text":"On","color":"gold","italic":false}','{"text":"Off","color":"gray","italic":false}']}} 2
execute if score #rp_steps_left kbt.settings matches 0 run replaceitem block ~ ~ ~ container.14 minecraft:paper{kbt_menu:1b,kbt_action:"rp_steps_left",display:{Name:'{"text":"Steps Left","color":"yellow","bold":true,"italic":false}',Lore:['{"text":"On","color":"gray","italic":false}','{"text":"Off","color":"gold","italic":false}']}} 2
scoreboard players operation @s kbt.rp_steps = #rp_steps_left kbt.settings
execute unless score #rp_locator kbt.settings matches 1 run replaceitem block ~ ~ ~ container.11 minecraft:compass{kbt_menu:1b,kbt_action:"rp_locator",display:{Name:'{"text":"Action Locator","color":"yellow","bold":true,"italic":false}',Lore:['{"text":"On","color":"gray","italic":false}','{"text":"Off","color":"gold","italic":false}']}} 2
execute if score #rp_locator kbt.settings matches 1 run replaceitem block ~ ~ ~ container.11 minecraft:compass{kbt_menu:1b,kbt_action:"rp_locator",display:{Name:'{"text":"Action Locator","color":"yellow","bold":true,"italic":false}',Lore:['{"text":"On","color":"gold","italic":false}','{"text":"Off","color":"gray","italic":false}']}} 2
scoreboard players operation @s kbt.rp_locator = #rp_locator kbt.settings
function kbt:settings/info/render
function kbt:settings/action_bar/render_timer
