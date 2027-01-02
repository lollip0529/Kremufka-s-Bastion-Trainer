scoreboard players set #rp_copy kbt.settings 1
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~80 ~0 ~64 ~95 ~15 ~79 1016 128 1000 all
scoreboard players set #rp_floor_air kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 if block ~80 ~1 ~64 minecraft:air if block 1016 129 1000 minecraft:air positioned 1016 128 1000 run function kbt:routes/practice/job/check_floor
execute if score #rp_floor_air kbt.settings matches 1 if blocks ~80 ~1 ~64 ~95 ~15 ~79 1016 129 1000 all store success score #rp_section_same kbt.settings run clone ~80 ~ ~64 ~95 ~1 ~79 1016 128 1000 replace force
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~80 ~0 ~64 ~95 ~15 ~79 1016 128 1000 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~80 ~16 ~64 ~95 ~31 ~79 1016 144 1000 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~80 ~16 ~64 ~95 ~31 ~79 1016 144 1000 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~80 ~32 ~64 ~95 ~47 ~79 1016 160 1000 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~80 ~32 ~64 ~95 ~47 ~79 1016 160 1000 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~80 ~48 ~64 ~95 ~63 ~79 1016 176 1000 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~80 ~48 ~64 ~95 ~63 ~79 1016 176 1000 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~80 ~64 ~64 ~95 ~79 ~79 1016 192 1000 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~80 ~64 ~64 ~95 ~79 ~79 1016 192 1000 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~80 ~80 ~64 ~95 ~95 ~79 1016 208 1000 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~80 ~80 ~64 ~95 ~95 ~79 1016 208 1000 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~80 ~96 ~64 ~95 ~111 ~79 1016 224 1000 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~80 ~96 ~64 ~95 ~111 ~79 1016 224 1000 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~80 ~112 ~64 ~95 ~127 ~79 1016 240 1000 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~80 ~112 ~64 ~95 ~127 ~79 1016 240 1000 replace force
