extends BaseSkill
class_name HealingOrbsUseSkill

@export var orb_amount:= 5
var healing_orbs = preload("res://resources/StatusEffects/healing_orb.tres")

func use_skill(enemy_manager,party_manager,selected_character_index,enemy_targets: Array[Enemy],ally_targets: Array[Character],weapon: Weapon):
	var current_character = party_manager.get_character(selected_character_index)
	for ally in ally_targets:
		if ally:
			ally.apply_status(healing_orbs,orb_amount)
