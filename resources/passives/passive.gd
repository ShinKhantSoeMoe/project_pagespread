extends Resource
class_name Passive

@export var passive_name: String = ""
@export var description: String = ""

func on_healing(character: Character, heal: int) -> int:
	return heal
