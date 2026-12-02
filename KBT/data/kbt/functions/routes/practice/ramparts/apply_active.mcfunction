scoreboard players set #bb_clean_fixed kbt.settings 0
scoreboard players set #bb_clean kbt.settings 0
function bastionbuilder:internal/fast/init
execute store result score #rr_tile_drops kbt.settings run gamerule doTileDrops
execute store result score #rr_mob_loot kbt.settings run gamerule doMobLoot
gamerule doTileDrops false
gamerule doMobLoot false
scoreboard players operation #rr_mobs kbt.settings = bastion_mobs bastion.settings
scoreboard players operation #rr_labels kbt.settings = id_piglins bastion.settings
scoreboard players set bastion_mobs bastion.settings 0
execute if data storage kbt:route_practice route.mobs[{type:"minecraft:piglin"}] run scoreboard players set bastion_mobs bastion.settings 1
execute if score #rp_mob_policy kbt.settings matches 1 if score #rp_run_piglins kbt.settings matches 1 run scoreboard players set bastion_mobs bastion.settings 1
execute if score #rp_mob_policy kbt.settings matches 1 if score #rp_run_piglins kbt.settings matches 2 run scoreboard players set bastion_mobs bastion.settings 0
scoreboard players set id_piglins bastion.settings 1

function kbt:routes/practice/origin/read
execute if score #rp_origin_x kbt.settings matches 0 positioned 1000 0 1000 run function kbt:routes/practice/ramparts/place
execute if score #rp_origin_x kbt.settings matches 8 if score #rp_origin_z kbt.settings matches 8 positioned 992 0 992 run function kbt:routes/practice/ramparts/place
execute if score #rp_origin_x kbt.settings matches 8 if score #rp_origin_z kbt.settings matches 9 positioned 992 0 991 run function kbt:routes/practice/ramparts/place
execute if score #rp_origin_x kbt.settings matches 9 if score #rp_origin_z kbt.settings matches 9 positioned 991 0 991 run function kbt:routes/practice/ramparts/place

scoreboard players operation bastion_mobs bastion.settings = #rr_mobs kbt.settings
scoreboard players operation id_piglins bastion.settings = #rr_labels kbt.settings
execute if score #rr_tile_drops kbt.settings matches 1 run gamerule doTileDrops true
execute if score #rr_mob_loot kbt.settings matches 1 run gamerule doMobLoot true
function kbt:routes/practice/mobs/capture
data modify storage kbt:route_practice rampart_mobs set from storage kbt:route_mobs captured
function kbt:debug/initialize
