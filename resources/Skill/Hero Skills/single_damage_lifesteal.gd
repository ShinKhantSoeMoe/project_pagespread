extends BaseSkill
class_name SingleDamageLifeSkillUseSkill

@export var base_damage = 0

func use_skill(enemy_manager,party_manager,selected_character_index,enemy_targets: Array[Enemy],ally_targets: Array[Character],weapon: Weapon):
	var total_damage= weapon.damage + base_damage
	var current_character = party_manager.get_character(selected_character_index)
	for enemy in enemy_targets:
		if enemy:
			enemy.take_damage(total_damage)
	var heal_amount = current_character.give_healing(total_damage/2)
	current_character.heal(heal_amount)
