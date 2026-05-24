extends BaseSkill
class_name SwapTwoEnemyUseSkill

@export var base_damage = 0

func use_skill(enemy_manager,party_manager,selected_character_index,enemy_targets: Array[Enemy],ally_targets: Array[Character],weapon: Weapon):
	var enemyIndexs:Array = []
	for enemy in enemy_targets:
		if enemy:
			enemyIndexs.append(enemy.get_enemy_index())
	enemy_manager.swap_characters(enemyIndexs[0],enemyIndexs[1])
