extends Node2D

@export var current_character_resource: Array[Character]= []
var current_party: Array[Character] = []

func _ready():
	for i in range(2):
		var instance = current_character_resource[i].duplicate() as Character
		
		instance.current_health = instance.MAX_HEALTH
		current_party.append(instance)
		

func get_party():
	return current_party

func get_party_size():
	return current_party.size()

func get_character(character_index: int):
	return current_party[character_index]

func swap_characters(ch1_index: int,ch2_index: int):
	var temp = current_party[ch1_index]
	current_party[ch1_index] = current_party[ch2_index]
	current_party[ch2_index] = temp

func move_character(ch_index: int,move_index:int):
	var ch = current_party.pop_at(ch_index)
	current_party.insert(move_index, ch)

func reset_party_turn():
	for character in current_party:
		character.reset_turn()
