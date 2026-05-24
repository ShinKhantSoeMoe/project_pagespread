extends StatusEffect
class_name BurnEffect

@export var damage_per_stack: int = 1

func on_turn_start(character: Character) -> void:
	print(stacks)
	character.take_damage(damage_per_stack * stacks)

func on_turn_start_enemy(character: Enemy) -> void:
	print(stacks)
	character.take_damage(damage_per_stack * stacks)
