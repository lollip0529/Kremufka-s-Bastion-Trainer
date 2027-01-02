scoreboard players set #rp_copy kbt.settings 1
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~96 ~0 ~64 ~111 ~15 ~79 1032 128 1000 all
scoreboard players set #rp_floor_air kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 if block ~96 ~1 ~64 minecraft:air if block 1032 129 1000 minecraft:air positioned 1032 128 1000 run function kbt:routes/practice/job/check_floor
execute if score #rp_floor_air kbt.settings matches 1 if blocks ~96 ~1 ~64 ~111 ~15 ~79 1032 129 1000 all store success score #rp_section_same kbt.settings run clone ~96 ~ ~64 ~111 ~1 ~79 1032 128 1000 replace force
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~96 ~0 ~64 ~111 ~15 ~79 1032 128 1000 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~96 ~16 ~64 ~111 ~31 ~79 1032 144 1000 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~96 ~16 ~64 ~111 ~31 ~79 1032 144 1000 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~96 ~32 ~64 ~111 ~47 ~79 1032 160 1000 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~96 ~32 ~64 ~111 ~47 ~79 1032 160 1000 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~96 ~48 ~64 ~111 ~63 ~79 1032 176 1000 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~96 ~48 ~64 ~111 ~63 ~79 1032 176 1000 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~96 ~64 ~64 ~111 ~79 ~79 1032 192 1000 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~96 ~64 ~64 ~111 ~79 ~79 1032 192 1000 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~96 ~80 ~64 ~111 ~95 ~79 1032 208 1000 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~96 ~80 ~64 ~111 ~95 ~79 1032 208 1000 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~96 ~96 ~64 ~111 ~111 ~79 1032 224 1000 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~96 ~96 ~64 ~111 ~111 ~79 1032 224 1000 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~96 ~112 ~64 ~111 ~127 ~79 1032 240 1000 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~96 ~112 ~64 ~111 ~127 ~79 1032 240 1000 replace force
