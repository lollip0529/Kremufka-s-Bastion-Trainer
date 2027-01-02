scoreboard players set #rp_copy kbt.settings 1
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~64 ~0 ~112 ~79 ~15 ~127 1000 128 1048 all
scoreboard players set #rp_floor_air kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 if block ~64 ~1 ~112 minecraft:air if block 1000 129 1048 minecraft:air positioned 1000 128 1048 run function kbt:routes/practice/job/check_floor
execute if score #rp_floor_air kbt.settings matches 1 if blocks ~64 ~1 ~112 ~79 ~15 ~127 1000 129 1048 all store success score #rp_section_same kbt.settings run clone ~64 ~ ~112 ~79 ~1 ~127 1000 128 1048 replace force
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~64 ~0 ~112 ~79 ~15 ~127 1000 128 1048 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~64 ~16 ~112 ~79 ~31 ~127 1000 144 1048 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~64 ~16 ~112 ~79 ~31 ~127 1000 144 1048 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~64 ~32 ~112 ~79 ~47 ~127 1000 160 1048 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~64 ~32 ~112 ~79 ~47 ~127 1000 160 1048 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~64 ~48 ~112 ~79 ~63 ~127 1000 176 1048 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~64 ~48 ~112 ~79 ~63 ~127 1000 176 1048 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~64 ~64 ~112 ~79 ~79 ~127 1000 192 1048 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~64 ~64 ~112 ~79 ~79 ~127 1000 192 1048 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~64 ~80 ~112 ~79 ~95 ~127 1000 208 1048 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~64 ~80 ~112 ~79 ~95 ~127 1000 208 1048 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~64 ~96 ~112 ~79 ~111 ~127 1000 224 1048 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~64 ~96 ~112 ~79 ~111 ~127 1000 224 1048 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~64 ~112 ~112 ~79 ~127 ~127 1000 240 1048 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~64 ~112 ~112 ~79 ~127 ~127 1000 240 1048 replace force
