extends Node

signal UpdateCharacterStats(characters: Array[Character])
signal UpdateEnemyStats(enemies: Array[Enemy])
signal UpdateGUI(character: Character)
signal UpdateTarget(characters: Array[Character])
signal UpdateEnemyTarget(enemies: Array[Enemy])
signal UpdateStatusEffect(characters: Array[Character])
signal UpdateEnemyStatusEffect(enemies: Array[Enemy])

func emit_character_updated(characters: Array[Character],character_index: int):
	emit_signal("UpdateCharacterStats", characters, character_index)

func emit_enemy_updated(enemies: Array[Enemy]):
	emit_signal("UpdateEnemyStats", enemies)

func emit_gui_updated(character: Character, skill_index: int):
	emit_signal("UpdateGUI", character, skill_index)

func emit_enemy_target_updated(enemies: Array[Enemy],character_index: int):
	emit_signal("UpdateEnemyTarget", enemies, character_index)

func emit_target_updated(characters: Array[Character],character_index: int):
	emit_signal("UpdateTarget", characters, character_index)

func emit_enemy_status_effect_updated(enemies: Array[Enemy],character_index: int):
	emit_signal("UpdateEnemyStatusEffect", enemies, character_index)

func emit_status_effect_updated(characters: Array[Character],character_index: int):
	emit_signal("UpdateStatusEffect", characters, character_index)
