extends BaseSkill
class_name SingleHealUseSkill

@export var base_heal:= 0

func use_skill(enemy_targets: Array[Enemy],ally_targets: Array[Character],weapon: Weapon):
	for ally in ally_targets:
		if ally:
			ally.heal(weapon.damage + base_heal)
