scoreboard players set #rp_copy kbt.settings 1
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~0 ~0 ~64 ~15 ~15 ~79 936 128 1000 all
scoreboard players set #rp_floor_air kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 if block ~0 ~1 ~64 minecraft:air if block 936 129 1000 minecraft:air positioned 936 128 1000 run function kbt:routes/practice/job/check_floor
execute if score #rp_floor_air kbt.settings matches 1 if blocks ~0 ~1 ~64 ~15 ~15 ~79 936 129 1000 all store success score #rp_section_same kbt.settings run clone ~0 ~ ~64 ~15 ~1 ~79 936 128 1000 replace force
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~0 ~0 ~64 ~15 ~15 ~79 936 128 1000 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~0 ~16 ~64 ~15 ~31 ~79 936 144 1000 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~0 ~16 ~64 ~15 ~31 ~79 936 144 1000 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~0 ~32 ~64 ~15 ~47 ~79 936 160 1000 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~0 ~32 ~64 ~15 ~47 ~79 936 160 1000 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~0 ~48 ~64 ~15 ~63 ~79 936 176 1000 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~0 ~48 ~64 ~15 ~63 ~79 936 176 1000 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~0 ~64 ~64 ~15 ~79 ~79 936 192 1000 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~0 ~64 ~64 ~15 ~79 ~79 936 192 1000 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~0 ~80 ~64 ~15 ~95 ~79 936 208 1000 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~0 ~80 ~64 ~15 ~95 ~79 936 208 1000 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~0 ~96 ~64 ~15 ~111 ~79 936 224 1000 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~0 ~96 ~64 ~15 ~111 ~79 936 224 1000 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~0 ~112 ~64 ~15 ~127 ~79 936 240 1000 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~0 ~112 ~64 ~15 ~127 ~79 936 240 1000 replace force
