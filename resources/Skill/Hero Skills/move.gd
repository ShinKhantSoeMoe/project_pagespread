extends BaseSkill
class_name Move

@export var base_move = 0

func use_skill(enemy_manager,party_manager,selected_character_index,enemy_targets: Array[Enemy],ally_targets: Array[Character],weapon: Weapon):
	for ally in ally_targets:
		if ally:
			party_manager.swap_characters(selected_character_index,ally.get_character_index())
			print('swap')
