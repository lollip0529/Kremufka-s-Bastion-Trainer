scoreboard players set #rp_copy kbt.settings 1
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~80 ~0 ~16 ~95 ~15 ~31 1016 128 952 all
scoreboard players set #rp_floor_air kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 if block ~80 ~1 ~16 minecraft:air if block 1016 129 952 minecraft:air positioned 1016 128 952 run function kbt:routes/practice/job/check_floor
execute if score #rp_floor_air kbt.settings matches 1 if blocks ~80 ~1 ~16 ~95 ~15 ~31 1016 129 952 all store success score #rp_section_same kbt.settings run clone ~80 ~ ~16 ~95 ~1 ~31 1016 128 952 replace force
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~80 ~0 ~16 ~95 ~15 ~31 1016 128 952 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~80 ~16 ~16 ~95 ~31 ~31 1016 144 952 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~80 ~16 ~16 ~95 ~31 ~31 1016 144 952 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~80 ~32 ~16 ~95 ~47 ~31 1016 160 952 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~80 ~32 ~16 ~95 ~47 ~31 1016 160 952 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~80 ~48 ~16 ~95 ~63 ~31 1016 176 952 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~80 ~48 ~16 ~95 ~63 ~31 1016 176 952 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~80 ~64 ~16 ~95 ~79 ~31 1016 192 952 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~80 ~64 ~16 ~95 ~79 ~31 1016 192 952 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~80 ~80 ~16 ~95 ~95 ~31 1016 208 952 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~80 ~80 ~16 ~95 ~95 ~31 1016 208 952 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~80 ~96 ~16 ~95 ~111 ~31 1016 224 952 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~80 ~96 ~16 ~95 ~111 ~31 1016 224 952 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~80 ~112 ~16 ~95 ~127 ~31 1016 240 952 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~80 ~112 ~16 ~95 ~127 ~31 1016 240 952 replace force
