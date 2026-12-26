# The open_chest statistic is the only opening check. Do not raycast from the
# player: trading-hole blocks and piglin pushes must not cancel a real opening.
# Consume one pending chest task per event, including its double-chest partner.
execute if score #rp_active kbt.settings matches 1 if entity @s[tag=kbt.rp_runner] at @e[type=minecraft:armor_stand,tag=kbt.rp_marker,scores={kbt.rp_type=23,kbt.rp_done=0},sort=nearest,limit=1] run function kbt:routes/practice/loot/open
