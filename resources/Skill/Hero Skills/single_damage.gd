extends BaseSkill
class_name SingleDamageUseSkill

@export var base_damage = 0

func use_skill(enemy_manager,party_manager,selected_character_index,enemy_targets: Array[Enemy],ally_targets: Array[Character],weapon: Weapon):
	for enemy in enemy_targets:
		if enemy:
			enemy.take_damage(weapon.damage + base_damage)
