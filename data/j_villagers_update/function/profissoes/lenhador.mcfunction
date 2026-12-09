execute if entity @n[tag=agressive,distance=..15] run return fail


execute as @s[scores={j.cooldown=1..}] run return -1

data merge entity @s {NoAI:1b}
data merge entity @s {NoAI:0b}

execute if entity @n[tag=j.parte_de_arvore,distance=..50] run return run function j_villagers_update:fazer/cortar_arvore/main
execute if data entity @s[tag=j.lenhador] Inventory[0] run return run function j_villagers_update:fazer/guardar_itens/main

execute as @s[scores={j.cooldown=1..}] run return -1

function j_villagers_update:fazer/procurar_arvore/area

