# vai ate o estoque
effect give @s slowness 2 3 true
scoreboard players set @s j.mob.speed 25

execute if score @s j.cooldown_virar matches 0 run rotate @s facing entity @n[tag=j.estoque] feet
execute unless entity @n[tag=j.estoque,distance=..1] run return run function j_ai:move

# guarda itens
playsound block.chest.open neutral @a[distance=..10]
function j_villagers_update:fazer/guardar_itens/macro1 with entity @s Inventory[0]