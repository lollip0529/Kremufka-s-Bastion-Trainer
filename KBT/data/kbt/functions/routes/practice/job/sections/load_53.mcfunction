scoreboard players set #rp_copy kbt.settings 1
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~96 ~0 ~80 ~111 ~15 ~95 1032 128 1016 all
scoreboard players set #rp_floor_air kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 if block ~96 ~1 ~80 minecraft:air if block 1032 129 1016 minecraft:air positioned 1032 128 1016 run function kbt:routes/practice/job/check_floor
execute if score #rp_floor_air kbt.settings matches 1 if blocks ~96 ~1 ~80 ~111 ~15 ~95 1032 129 1016 all store success score #rp_section_same kbt.settings run clone ~96 ~ ~80 ~111 ~1 ~95 1032 128 1016 replace force
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~96 ~0 ~80 ~111 ~15 ~95 1032 128 1016 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~96 ~16 ~80 ~111 ~31 ~95 1032 144 1016 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~96 ~16 ~80 ~111 ~31 ~95 1032 144 1016 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~96 ~32 ~80 ~111 ~47 ~95 1032 160 1016 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~96 ~32 ~80 ~111 ~47 ~95 1032 160 1016 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~96 ~48 ~80 ~111 ~63 ~95 1032 176 1016 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~96 ~48 ~80 ~111 ~63 ~95 1032 176 1016 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~96 ~64 ~80 ~111 ~79 ~95 1032 192 1016 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~96 ~64 ~80 ~111 ~79 ~95 1032 192 1016 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~96 ~80 ~80 ~111 ~95 ~95 1032 208 1016 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~96 ~80 ~80 ~111 ~95 ~95 1032 208 1016 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~96 ~96 ~80 ~111 ~111 ~95 1032 224 1016 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~96 ~96 ~80 ~111 ~111 ~95 1032 224 1016 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~96 ~112 ~80 ~111 ~127 ~95 1032 240 1016 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~96 ~112 ~80 ~111 ~127 ~95 1032 240 1016 replace force
