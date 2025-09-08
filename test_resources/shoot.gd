extends Node

func use_skill(skill:Skill, targets: Array[Enemy],ally_targets:Array[Character], weapon: int):
	var damage = skill.base_damage + weapon
	for target in targets:
		target.take_damage(damage)
		print(target.current_health)
