scoreboard players set #rp_copy kbt.settings 1
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~80 ~0 ~96 ~95 ~15 ~111 1016 128 1032 all
scoreboard players set #rp_floor_air kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 if block ~80 ~1 ~96 minecraft:air if block 1016 129 1032 minecraft:air positioned 1016 128 1032 run function kbt:routes/practice/job/check_floor
execute if score #rp_floor_air kbt.settings matches 1 if blocks ~80 ~1 ~96 ~95 ~15 ~111 1016 129 1032 all store success score #rp_section_same kbt.settings run clone ~80 ~ ~96 ~95 ~1 ~111 1016 128 1032 replace force
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~80 ~0 ~96 ~95 ~15 ~111 1016 128 1032 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~80 ~16 ~96 ~95 ~31 ~111 1016 144 1032 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~80 ~16 ~96 ~95 ~31 ~111 1016 144 1032 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~80 ~32 ~96 ~95 ~47 ~111 1016 160 1032 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~80 ~32 ~96 ~95 ~47 ~111 1016 160 1032 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~80 ~48 ~96 ~95 ~63 ~111 1016 176 1032 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~80 ~48 ~96 ~95 ~63 ~111 1016 176 1032 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~80 ~64 ~96 ~95 ~79 ~111 1016 192 1032 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~80 ~64 ~96 ~95 ~79 ~111 1016 192 1032 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~80 ~80 ~96 ~95 ~95 ~111 1016 208 1032 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~80 ~80 ~96 ~95 ~95 ~111 1016 208 1032 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~80 ~96 ~96 ~95 ~111 ~111 1016 224 1032 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~80 ~96 ~96 ~95 ~111 ~111 1016 224 1032 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~80 ~112 ~96 ~95 ~127 ~111 1016 240 1032 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~80 ~112 ~96 ~95 ~127 ~111 1016 240 1032 replace force
