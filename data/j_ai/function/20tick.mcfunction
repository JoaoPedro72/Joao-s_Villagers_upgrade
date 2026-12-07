execute unless score 20 j.ticks matches 1 run return fail

execute as @e[tag=AI] at @s run function j_ai:20_tick_as_ai

execute as @e[scores={j.cooldown_virar=1..}] run scoreboard players remove @s j.cooldown_virar 1
