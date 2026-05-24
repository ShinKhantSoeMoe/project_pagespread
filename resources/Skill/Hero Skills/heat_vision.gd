extends BaseSkill
class_name HeatVisionUseSkill

@export var burn_amount:= 1
@export var damage_amount:= 5
var burn = preload("res://resources/StatusEffects/burn.tres")

func use_skill(enemy_manager,party_manager,selected_character_index,enemy_targets: Array[Enemy],ally_targets: Array[Character],weapon: Weapon):
	var current_character = party_manager.get_character(selected_character_index)
	for enemy in enemy_targets:
		if enemy:
			enemy.take_damage(damage_amount)
			enemy.apply_status(burn,burn_amount)
