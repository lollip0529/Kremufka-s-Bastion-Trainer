function kbt:loadout/sign/route_lobby
execute in minecraft:the_nether run kill @e[type=minecraft:armor_stand,tag=kbt.route_lobby_marker]
execute in minecraft:the_nether run summon minecraft:armor_stand -1000 131 1004 {Tags:["kbt.route_lobby_marker"],Invisible:1b,Marker:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,CustomName:'{"text":"","bold":true,"extra":[{"text":"S","color":"#005A80"},{"text":"t","color":"#007C96"},{"text":"a","color":"#009FAD"},{"text":"r","color":"#00C3C5"},{"text":"t","color":"#00E5DB"}]}',CustomNameVisible:1b}
execute in minecraft:the_nether run function kbt:routes/tutorial/create
execute in minecraft:the_nether run function kbt:routes/lobby/buttons/create
execute in minecraft:the_nether run function kbt:routes/lobby/buttons/create_import
execute in minecraft:the_nether run summon minecraft:armor_stand -1000 131 998 {Tags:["kbt.route_lobby_marker"],Invisible:1b,Marker:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,CustomName:'{"text":"","bold":true,"extra":[{"text":"B","color":"#005A80"},{"text":"a","color":"#00889E"},{"text":"c","color":"#00B7BD"},{"text":"k","color":"#00E5DB"}]}',CustomNameVisible:1b}
