extends BaseSkill
class_name SwapEnemiesUseSkill

@export var base_heal:= 0

func use_skill(enemy_manager,party_manager,selected_character_index,enemy_targets: Array[Enemy],ally_targets: Array[Character],weapon: Weapon):
	var current_character = party_manager.get_character(selected_character_index)
	var total_heal = current_character.give_healing(base_heal)
	for ally in ally_targets:
		if ally:
			ally.heal(total_heal)
