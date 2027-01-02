# The first protected piece begins at X 986. Stop tracking when a player crosses X 972.
execute if score #arena_pad kbt.settings matches 0 if entity @a[gamemode=!spectator,x=972,y=120,z=928,dx=99,dy=143,dz=143] run scoreboard players set #west_watch kbt.settings 0
execute if score #arena_pad kbt.settings matches 0 if entity @a[gamemode=creative,x=928,y=120,z=928,dx=143,dy=143,dz=143] run scoreboard players set #west_watch kbt.settings 0
execute if score #arena_pad kbt.settings matches 1 if entity @a[gamemode=!spectator,x=1996,y=120,z=928,dx=99,dy=143,dz=143] run scoreboard players set #west_watch kbt.settings 0
execute if score #arena_pad kbt.settings matches 1 if entity @a[gamemode=creative,x=1952,y=120,z=928,dx=143,dy=143,dz=143] run scoreboard players set #west_watch kbt.settings 0
execute if score #arena_pad kbt.settings matches 2 if entity @a[gamemode=!spectator,x=1484,y=120,z=928,dx=99,dy=143,dz=143] run scoreboard players set #west_watch kbt.settings 0
execute if score #arena_pad kbt.settings matches 2 if entity @a[gamemode=creative,x=1440,y=120,z=928,dx=143,dy=143,dz=143] run scoreboard players set #west_watch kbt.settings 0
