extends Node

func use_skill(skill:Skill, enemy_targets: Array[Enemy],ally_targets:Array[Character], weapon: int):
	var damage = skill.base_damage + weapon
	for target in ally_targets:
		target.heal(5)
		print(target.current_health)
