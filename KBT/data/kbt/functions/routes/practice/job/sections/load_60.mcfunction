scoreboard players set #rp_copy kbt.settings 1
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~112 ~0 ~64 ~127 ~15 ~79 1048 128 1000 all
scoreboard players set #rp_floor_air kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 if block ~112 ~1 ~64 minecraft:air if block 1048 129 1000 minecraft:air positioned 1048 128 1000 run function kbt:routes/practice/job/check_floor
execute if score #rp_floor_air kbt.settings matches 1 if blocks ~112 ~1 ~64 ~127 ~15 ~79 1048 129 1000 all store success score #rp_section_same kbt.settings run clone ~112 ~ ~64 ~127 ~1 ~79 1048 128 1000 replace force
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~112 ~0 ~64 ~127 ~15 ~79 1048 128 1000 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~112 ~16 ~64 ~127 ~31 ~79 1048 144 1000 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~112 ~16 ~64 ~127 ~31 ~79 1048 144 1000 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~112 ~32 ~64 ~127 ~47 ~79 1048 160 1000 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~112 ~32 ~64 ~127 ~47 ~79 1048 160 1000 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~112 ~48 ~64 ~127 ~63 ~79 1048 176 1000 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~112 ~48 ~64 ~127 ~63 ~79 1048 176 1000 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~112 ~64 ~64 ~127 ~79 ~79 1048 192 1000 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~112 ~64 ~64 ~127 ~79 ~79 1048 192 1000 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~112 ~80 ~64 ~127 ~95 ~79 1048 208 1000 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~112 ~80 ~64 ~127 ~95 ~79 1048 208 1000 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~112 ~96 ~64 ~127 ~111 ~79 1048 224 1000 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~112 ~96 ~64 ~127 ~111 ~79 1048 224 1000 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~112 ~112 ~64 ~127 ~127 ~79 1048 240 1000 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~112 ~112 ~64 ~127 ~127 ~79 1048 240 1000 replace force
