data remove storage kbt:route_practice regeneration
data remove storage kbt:route_practice phase_retry
tag @s remove kbt.rp_regen
function kbt:routes/timer/abort
scoreboard players set @s kbt.run 0
execute if entity @s[scores={kbt.hp=0}] run tag @s add kbt.rp_respawn
execute if entity @s[scores={kbt.hp=0}] run tag @s add kbt.rp_phase_respawn
execute unless entity @s[scores={kbt.hp=0}] run function kbt:routes/practice/return_lobby
