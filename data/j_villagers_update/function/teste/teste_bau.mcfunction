$scoreboard players set bau.slot j.num $(slot)
execute store result storage j:aux slot int 1 run scoreboard players add bau.slot j.num 1
execute if score bau.slot j.num matches 28 run return run scoreboard players set bau.slot j.num 0

$execute if data block ~ ~ ~ Items[{Slot:$(slot)b}] run return run function j_villagers_update:teste/teste_bau with storage j:aux

$item replace block ~ ~ ~ container.$(slot) from entity @s weapon.mainhand
item replace entity @s weapon.mainhand with air