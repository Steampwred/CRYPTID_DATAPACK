advancement revoke @s only cryptid:checktrim
execute if data entity @s active_effects[{id:"minecraft:absorption"}] run return fail

scoreboard players reset @s cryptid.runecount
execute if items entity @s armor.head *[minecraft:trim~{pattern:"cryptid:runicprotection"}] run scoreboard players add @s cryptid.runecount 1
execute if items entity @s armor.chest *[minecraft:trim~{pattern:"cryptid:runicprotection"}] run scoreboard players add @s cryptid.runecount 1
execute if items entity @s armor.legs *[minecraft:trim~{pattern:"cryptid:runicprotection"}] run scoreboard players add @s cryptid.runecount 1
execute if items entity @s armor.feet *[minecraft:trim~{pattern:"cryptid:runicprotection"}] run scoreboard players add @s cryptid.runecount 1

effect give @s absorption 60 0

execute if score @s cryptid.runecount matches 1 run damage @s 3 cryptid:truedamage

execute if score @s cryptid.runecount matches 2 run damage @s 2 cryptid:truedamage

execute if score @s cryptid.runecount matches 3 run damage @s 1 cryptid:truedamage
