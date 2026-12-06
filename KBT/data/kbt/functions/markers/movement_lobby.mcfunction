function kbt:practice/movement/selector/create
execute in minecraft:the_nether run kill @e[type=minecraft:armor_stand,tag=kbt.movement_lobby_marker]
execute in minecraft:the_nether run summon minecraft:armor_stand 1000 130.7 -997 {Tags:["kbt.movement_lobby_marker"],Invisible:1b,Marker:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,CustomName:'{"text":"","bold":true,"extra":[{"text":"S","color":"#005A80"},{"text":"t","color":"#007C96"},{"text":"a","color":"#009FAD"},{"text":"r","color":"#00C3C5"},{"text":"t","color":"#00E5DB"}]}',CustomNameVisible:1b}
execute in minecraft:the_nether run function kbt:movement/tutorial/create
execute in minecraft:the_nether run summon minecraft:armor_stand 1000 131 -1003 {Tags:["kbt.movement_lobby_marker"],Invisible:1b,Marker:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,CustomName:'{"text":"","bold":true,"extra":[{"text":"B","color":"#005A80"},{"text":"a","color":"#00889E"},{"text":"c","color":"#00B7BD"},{"text":"k","color":"#00E5DB"}]}',CustomNameVisible:1b}
execute in minecraft:the_nether run function kbt:movement/creator/button/create
function kbt:markers/movement_playlist
