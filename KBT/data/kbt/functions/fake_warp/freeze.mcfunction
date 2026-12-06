scoreboard players set @s kbt.fw_ai 0
scoreboard players set @s kbt.fw_grav 0
scoreboard players set @s kbt.fw_inv 0
execute store result score @s kbt.fw_ai run data get entity @s NoAI
execute store result score @s kbt.fw_grav run data get entity @s NoGravity
execute store result score @s kbt.fw_inv run data get entity @s Invulnerable
data merge entity @s {NoAI:1b,NoGravity:1b,Invulnerable:1b,Motion:[0d,0d,0d]}
tag @s add kbt.fw_mob
tag @s add kbt.fw_pending
function kbt:fake_warp/save_anchor
scoreboard players add #fw_total kbt.settings 1
