scoreboard players set #west_watch kbt.settings 0
function kbt:arena/lava_fix/cancel
scoreboard players operation #lava_shift kbt.settings = #lava_requested_shift kbt.settings
execute if score #arena_pad kbt.settings matches 1 run scoreboard players set #lava_shift kbt.settings 5
execute if score #arena_pad kbt.settings matches 2 run scoreboard players set #lava_shift kbt.settings 6
function kbt:arena/lava_fix/full/init
execute if score #lava_shift kbt.settings matches 5 in minecraft:the_nether positioned 2015.5 130 991.5 rotated 0 0 run function kbt:arena/lava_fix/full/setup
execute if score #lava_shift kbt.settings matches 6 in minecraft:the_nether positioned 1503.5 130 991.5 rotated 0 0 run function kbt:arena/lava_fix/full/setup
execute if score #lava_shift kbt.settings matches 3 in minecraft:the_nether positioned 991.5 130 991.5 rotated 0 0 run function kbt:arena/lava_fix/full/setup
execute if score #lava_shift kbt.settings matches 2 in minecraft:the_nether positioned 992.5 130 991.5 rotated 0 0 run function kbt:arena/lava_fix/full/setup
execute if score #lava_shift kbt.settings matches 1 in minecraft:the_nether positioned 992.5 130 992.5 rotated 0 0 run function kbt:arena/lava_fix/full/setup
execute unless score #lava_shift kbt.settings matches 1..6 in minecraft:the_nether positioned 1000.5 130 1000.5 rotated 0 0 run function kbt:arena/lava_fix/full/setup
execute if score #lava_shift kbt.settings matches 5 in minecraft:the_nether positioned 2015 130 991 run function kbt:arena/lava_fix/capture_setup
execute if score #lava_shift kbt.settings matches 6 in minecraft:the_nether positioned 1503 130 991 run function kbt:arena/lava_fix/capture_setup
execute if score #lava_shift kbt.settings matches 3 in minecraft:the_nether positioned 991 130 991 run function kbt:arena/lava_fix/capture_setup
execute if score #lava_shift kbt.settings matches 2 in minecraft:the_nether positioned 992 130 991 run function kbt:arena/lava_fix/capture_setup
execute if score #lava_shift kbt.settings matches 1 in minecraft:the_nether positioned 992 130 992 run function kbt:arena/lava_fix/capture_setup
execute unless score #lava_shift kbt.settings matches 1..6 in minecraft:the_nether positioned 1000 130 1000 run function kbt:arena/lava_fix/capture_setup
scoreboard players set #lava_stage kbt.settings 1
schedule function kbt:arena/lava_fix/activate 30t replace
schedule function kbt:arena/lava_fix/finish 32t replace
scoreboard players set #lava_wait kbt.settings 33
