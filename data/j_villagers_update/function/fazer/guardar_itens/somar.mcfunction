
$execute store result score iten_no_estoque j.num run data get entity @n[tag=j.estoque] data.Inventory[{id:"$(id)"}].count
$scoreboard players set iten_no_inventario j.num $(count)

$execute store result entity @n[tag=j.estoque] data.Inventory[{id:"$(id)"}].count int 1 run scoreboard players operation iten_no_estoque j.num += iten_no_inventario j.num
data remove entity @s Inventory[0]
