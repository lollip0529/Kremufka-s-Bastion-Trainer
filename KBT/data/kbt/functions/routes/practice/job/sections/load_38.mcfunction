scoreboard players set #rp_copy kbt.settings 1
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~64 ~0 ~96 ~79 ~15 ~111 1000 128 1032 all
scoreboard players set #rp_floor_air kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 if block ~64 ~1 ~96 minecraft:air if block 1000 129 1032 minecraft:air positioned 1000 128 1032 run function kbt:routes/practice/job/check_floor
execute if score #rp_floor_air kbt.settings matches 1 if blocks ~64 ~1 ~96 ~79 ~15 ~111 1000 129 1032 all store success score #rp_section_same kbt.settings run clone ~64 ~ ~96 ~79 ~1 ~111 1000 128 1032 replace force
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~64 ~0 ~96 ~79 ~15 ~111 1000 128 1032 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~64 ~16 ~96 ~79 ~31 ~111 1000 144 1032 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~64 ~16 ~96 ~79 ~31 ~111 1000 144 1032 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~64 ~32 ~96 ~79 ~47 ~111 1000 160 1032 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~64 ~32 ~96 ~79 ~47 ~111 1000 160 1032 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~64 ~48 ~96 ~79 ~63 ~111 1000 176 1032 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~64 ~48 ~96 ~79 ~63 ~111 1000 176 1032 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~64 ~64 ~96 ~79 ~79 ~111 1000 192 1032 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~64 ~64 ~96 ~79 ~79 ~111 1000 192 1032 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~64 ~80 ~96 ~79 ~95 ~111 1000 208 1032 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~64 ~80 ~96 ~79 ~95 ~111 1000 208 1032 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~64 ~96 ~96 ~79 ~111 ~111 1000 224 1032 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~64 ~96 ~96 ~79 ~111 ~111 1000 224 1032 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~64 ~112 ~96 ~79 ~127 ~111 1000 240 1032 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~64 ~112 ~96 ~79 ~127 ~111 1000 240 1032 replace force
