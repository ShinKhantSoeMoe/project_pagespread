extends Node

signal UpdateCharacterStats(characters: Array[Character])
signal UpdateEnemyStats(enemies: Array[Enemy])
signal UpdateGUI(character: Character)

func emit_character_updated(characters: Array[Character],character_index: int):
	emit_signal("UpdateCharacterStats", characters, character_index)

func emit_enemy_updated(enemies: Array[Enemy]):
	emit_signal("UpdateEnemyStats", enemies)

func emit_gui_updated(character: Character, skill_index: int):
	emit_signal("UpdateGUI", character, skill_index)
