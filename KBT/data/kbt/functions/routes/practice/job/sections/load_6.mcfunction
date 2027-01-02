scoreboard players set #rp_copy kbt.settings 1
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~0 ~0 ~96 ~15 ~15 ~111 936 128 1032 all
scoreboard players set #rp_floor_air kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 if block ~0 ~1 ~96 minecraft:air if block 936 129 1032 minecraft:air positioned 936 128 1032 run function kbt:routes/practice/job/check_floor
execute if score #rp_floor_air kbt.settings matches 1 if blocks ~0 ~1 ~96 ~15 ~15 ~111 936 129 1032 all store success score #rp_section_same kbt.settings run clone ~0 ~ ~96 ~15 ~1 ~111 936 128 1032 replace force
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~0 ~0 ~96 ~15 ~15 ~111 936 128 1032 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~0 ~16 ~96 ~15 ~31 ~111 936 144 1032 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~0 ~16 ~96 ~15 ~31 ~111 936 144 1032 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~0 ~32 ~96 ~15 ~47 ~111 936 160 1032 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~0 ~32 ~96 ~15 ~47 ~111 936 160 1032 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~0 ~48 ~96 ~15 ~63 ~111 936 176 1032 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~0 ~48 ~96 ~15 ~63 ~111 936 176 1032 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~0 ~64 ~96 ~15 ~79 ~111 936 192 1032 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~0 ~64 ~96 ~15 ~79 ~111 936 192 1032 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~0 ~80 ~96 ~15 ~95 ~111 936 208 1032 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~0 ~80 ~96 ~15 ~95 ~111 936 208 1032 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~0 ~96 ~96 ~15 ~111 ~111 936 224 1032 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~0 ~96 ~96 ~15 ~111 ~111 936 224 1032 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~0 ~112 ~96 ~15 ~127 ~111 936 240 1032 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~0 ~112 ~96 ~15 ~127 ~111 936 240 1032 replace force
