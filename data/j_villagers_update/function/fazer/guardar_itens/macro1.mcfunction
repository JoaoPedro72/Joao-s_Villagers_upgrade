$execute if data entity @n[tag=j.estoque] data.Inventory[{id:"$(id)"}] run return run function j_villagers_update:fazer/guardar_itens/somar with entity @s Inventory[0]

#novo item
data modify entity @n[tag=j.estoque] data.Inventory append from entity @s Inventory[0]
data remove entity @s Inventory[0]
