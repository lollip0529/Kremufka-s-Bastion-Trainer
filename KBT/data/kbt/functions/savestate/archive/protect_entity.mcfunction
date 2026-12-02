tag @s remove kbt.ss_frozen
data merge entity @s {NoGravity:1b,NoAI:1b,Invulnerable:1b,PersistenceRequired:1b,Motion:[0.0d,0.0d,0.0d],PortalCooldown:32767,Fire:-1s}
execute if entity @s[type=minecraft:item] run data merge entity @s {Age:-32768s,PickupDelay:32767s}
execute if entity @s[type=minecraft:tnt] run data merge entity @s {Fuse:32767s}
execute if entity @s[type=minecraft:falling_block] run data merge entity @s {Time:1}
