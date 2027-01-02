scoreboard players set #rp_copy kbt.settings 1
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~80 ~0 ~0 ~95 ~15 ~15 1016 128 936 all
scoreboard players set #rp_floor_air kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 if block ~80 ~1 ~0 minecraft:air if block 1016 129 936 minecraft:air positioned 1016 128 936 run function kbt:routes/practice/job/check_floor
execute if score #rp_floor_air kbt.settings matches 1 if blocks ~80 ~1 ~0 ~95 ~15 ~15 1016 129 936 all store success score #rp_section_same kbt.settings run clone ~80 ~ ~0 ~95 ~1 ~15 1016 128 936 replace force
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~80 ~0 ~0 ~95 ~15 ~15 1016 128 936 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~80 ~16 ~0 ~95 ~31 ~15 1016 144 936 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~80 ~16 ~0 ~95 ~31 ~15 1016 144 936 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~80 ~32 ~0 ~95 ~47 ~15 1016 160 936 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~80 ~32 ~0 ~95 ~47 ~15 1016 160 936 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~80 ~48 ~0 ~95 ~63 ~15 1016 176 936 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~80 ~48 ~0 ~95 ~63 ~15 1016 176 936 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~80 ~64 ~0 ~95 ~79 ~15 1016 192 936 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~80 ~64 ~0 ~95 ~79 ~15 1016 192 936 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~80 ~80 ~0 ~95 ~95 ~15 1016 208 936 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~80 ~80 ~0 ~95 ~95 ~15 1016 208 936 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~80 ~96 ~0 ~95 ~111 ~15 1016 224 936 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~80 ~96 ~0 ~95 ~111 ~15 1016 224 936 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~80 ~112 ~0 ~95 ~127 ~15 1016 240 936 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~80 ~112 ~0 ~95 ~127 ~15 1016 240 936 replace force
