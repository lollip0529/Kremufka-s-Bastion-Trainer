scoreboard players set #rp_copy kbt.settings 1
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~112 ~0 ~32 ~127 ~15 ~47 1048 128 968 all
scoreboard players set #rp_floor_air kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 if block ~112 ~1 ~32 minecraft:air if block 1048 129 968 minecraft:air positioned 1048 128 968 run function kbt:routes/practice/job/check_floor
execute if score #rp_floor_air kbt.settings matches 1 if blocks ~112 ~1 ~32 ~127 ~15 ~47 1048 129 968 all store success score #rp_section_same kbt.settings run clone ~112 ~ ~32 ~127 ~1 ~47 1048 128 968 replace force
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~112 ~0 ~32 ~127 ~15 ~47 1048 128 968 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~112 ~16 ~32 ~127 ~31 ~47 1048 144 968 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~112 ~16 ~32 ~127 ~31 ~47 1048 144 968 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~112 ~32 ~32 ~127 ~47 ~47 1048 160 968 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~112 ~32 ~32 ~127 ~47 ~47 1048 160 968 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~112 ~48 ~32 ~127 ~63 ~47 1048 176 968 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~112 ~48 ~32 ~127 ~63 ~47 1048 176 968 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~112 ~64 ~32 ~127 ~79 ~47 1048 192 968 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~112 ~64 ~32 ~127 ~79 ~47 1048 192 968 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~112 ~80 ~32 ~127 ~95 ~47 1048 208 968 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~112 ~80 ~32 ~127 ~95 ~47 1048 208 968 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~112 ~96 ~32 ~127 ~111 ~47 1048 224 968 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~112 ~96 ~32 ~127 ~111 ~47 1048 224 968 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~112 ~112 ~32 ~127 ~127 ~47 1048 240 968 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~112 ~112 ~32 ~127 ~127 ~47 1048 240 968 replace force
