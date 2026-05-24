extends Passive
class_name HealingBoostPassive

@export var bonus_heal_multiplier: float = 1.5 

func on_healing(character: Character, heal: int) -> int:
	print('xxx')
	if character.current_health == character.MAX_HEALTH:
		print('xxxxxxxx')
		return int(heal * bonus_heal_multiplier)
	return heal
