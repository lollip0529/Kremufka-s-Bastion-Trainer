tag @s remove kbt.ss_keep
function kbt:savestate/frozen_fields
data modify storage kbt:savestate patch.Rotation set from storage kbt:savestate entity.nbt.Rotation
execute if entity @s[type=minecraft:item] run data modify storage kbt:savestate patch.PickupDelay set from storage kbt:savestate entity.nbt.PickupDelay
execute if entity @s[type=minecraft:tnt] run data modify storage kbt:savestate patch.Fuse set from storage kbt:savestate entity.nbt.Fuse
execute if entity @s[type=minecraft:falling_block] run data modify storage kbt:savestate patch.Time set from storage kbt:savestate entity.nbt.Time
execute if data storage kbt:savestate entity.nbt.PortalCooldown run data modify storage kbt:savestate patch.PortalCooldown set from storage kbt:savestate entity.nbt.PortalCooldown
execute if data storage kbt:savestate entity.nbt.Fire run data modify storage kbt:savestate patch.Fire set from storage kbt:savestate entity.nbt.Fire
execute if data storage kbt:savestate entity.nbt.PersistenceRequired run data modify storage kbt:savestate patch.PersistenceRequired set from storage kbt:savestate entity.nbt.PersistenceRequired
execute if data storage kbt:savestate entity.nbt.ActiveEffects run data modify storage kbt:savestate patch.ActiveEffects set from storage kbt:savestate entity.nbt.ActiveEffects
data modify entity @s {} merge from storage kbt:savestate patch
tag @s add kbt.ss_frozen
scoreboard players set #ss_has_frozen kbt.settings 1
execute if data storage kbt:savestate entity.nbt{NoGravity:1b} run tag @s add kbt.ss_gravity
execute if data storage kbt:savestate entity.nbt{Invulnerable:1b} run tag @s add kbt.ss_invulnerable
execute if entity @s[type=minecraft:armor_stand] run function kbt:savestate/bind_entity_scores
execute if entity @s[type=minecraft:piglin] if data storage kbt:savestate entity.scores.kbt_origin store result score @s kbt.origin run data get storage kbt:savestate entity.scores.kbt_origin
