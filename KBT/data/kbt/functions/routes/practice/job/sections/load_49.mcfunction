scoreboard players set #rp_copy kbt.settings 1
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~96 ~0 ~16 ~111 ~15 ~31 1032 128 952 all
scoreboard players set #rp_floor_air kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 if block ~96 ~1 ~16 minecraft:air if block 1032 129 952 minecraft:air positioned 1032 128 952 run function kbt:routes/practice/job/check_floor
execute if score #rp_floor_air kbt.settings matches 1 if blocks ~96 ~1 ~16 ~111 ~15 ~31 1032 129 952 all store success score #rp_section_same kbt.settings run clone ~96 ~ ~16 ~111 ~1 ~31 1032 128 952 replace force
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~96 ~0 ~16 ~111 ~15 ~31 1032 128 952 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~96 ~16 ~16 ~111 ~31 ~31 1032 144 952 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~96 ~16 ~16 ~111 ~31 ~31 1032 144 952 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~96 ~32 ~16 ~111 ~47 ~31 1032 160 952 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~96 ~32 ~16 ~111 ~47 ~31 1032 160 952 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~96 ~48 ~16 ~111 ~63 ~31 1032 176 952 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~96 ~48 ~16 ~111 ~63 ~31 1032 176 952 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~96 ~64 ~16 ~111 ~79 ~31 1032 192 952 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~96 ~64 ~16 ~111 ~79 ~31 1032 192 952 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~96 ~80 ~16 ~111 ~95 ~31 1032 208 952 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~96 ~80 ~16 ~111 ~95 ~31 1032 208 952 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~96 ~96 ~16 ~111 ~111 ~31 1032 224 952 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~96 ~96 ~16 ~111 ~111 ~31 1032 224 952 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~96 ~112 ~16 ~111 ~127 ~31 1032 240 952 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~96 ~112 ~16 ~111 ~127 ~31 1032 240 952 replace force
