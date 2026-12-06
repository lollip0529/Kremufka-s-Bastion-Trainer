data remove block ~ ~ ~ Items[{tag:{kbt_menu:1b}}]
replaceitem block ~ ~ ~ container.4 minecraft:paper{kbt_menu:1b,kbt_action:"saturation_title",display:{Name:'{"text":"Saturation","color":"yellow","bold":true,"italic":false}'}} 1
replaceitem block ~ ~ ~ container.12 minecraft:red_dye{kbt_menu:1b,kbt_action:"saturation_minus",display:{Name:'{"text":"[-] Decrease","color":"red","bold":true,"italic":false}'}} 1
replaceitem block ~ ~ ~ container.14 minecraft:lime_dye{kbt_menu:1b,kbt_action:"saturation_plus",display:{Name:'{"text":"[+] Increase","color":"green","bold":true,"italic":false}'}} 1
replaceitem block ~ ~ ~ container.22 minecraft:arrow{kbt_menu:1b,kbt_action:"saturation_back",display:{Name:'{"text":"Back to Settings","color":"gold","italic":false}'}} 1
function kbt:settings/saturation/render
data modify block ~ ~ ~ Items[{tag:{kbt_menu:1b,kbt_action:"saturation"}}].Slot set value 13b
