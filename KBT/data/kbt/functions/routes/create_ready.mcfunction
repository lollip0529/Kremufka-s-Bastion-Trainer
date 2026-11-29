execute if entity @s[type=minecraft:player,scores={kbt.hp=1..}] run clear @s
execute unless entity @s[type=minecraft:player] run tellraw @a {"text":"Run /function kbt:routes/create as a player","color":"red"}
execute if entity @s[type=minecraft:player,scores={kbt.hp=1..}] run function kbt:routes/setup/open
