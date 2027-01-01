data modify storage kbt:fake_warp mob set from entity @s
scoreboard players set @s kbt.fw_ai 0
scoreboard players set @s kbt.fw_grav 0
scoreboard players set @s kbt.fw_inv 0
execute store result score @s kbt.fw_ai run data get storage kbt:fake_warp mob.NoAI
execute store result score @s kbt.fw_grav run data get storage kbt:fake_warp mob.NoGravity
execute store result score @s kbt.fw_inv run data get storage kbt:fake_warp mob.Invulnerable
data modify storage kbt:fake_warp current.pos set from storage kbt:fake_warp mob.Pos
data merge entity @s {NoAI:1b,NoGravity:1b,Invulnerable:1b,Motion:[0d,0d,0d]}
tag @s add kbt.fw_mob
tag @s add kbt.fw_pending
function kbt:fake_warp/save_anchor
scoreboard players add #fw_total kbt.settings 1
