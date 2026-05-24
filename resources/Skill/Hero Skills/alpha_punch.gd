extends BaseSkill
class_name AlphaPunchUseSkill

@export var base_damage = 15

func use_skill(enemy_manager,party_manager,selected_character_index,enemy_targets: Array[Enemy],ally_targets: Array[Character],weapon: Weapon):
	for enemy in enemy_targets:
		if enemy:
			enemy.take_damage(base_damage)
