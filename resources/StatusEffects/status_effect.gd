extends Resource
class_name StatusEffect

enum StatusType {
	PERMANENT,           
	PERMANENT_STACKABLE, 
	DECAYING,            
}

@export var effect_name: String = ""
@export var description: String = ""
@export var status_type: StatusType = StatusType.DECAYING
@export var max_stacks: int = 1
@export var img: Texture2D

var stacks: int = 1

func on_turn_start(character: Character) -> void:
	pass

func on_turn_start_enemy(character: Enemy) -> void:
	pass

func on_damage_received(character: Character, damage: int) -> int:
	return damage

func on_expire(character: Character) -> void:
	pass

## Called by character.tick_status_effects() — do NOT override in subclasses
func tick(character: Character) -> void:
	on_turn_start(character)
	match status_type:
		StatusType.DECAYING:
			stacks -= 1
		StatusType.PERMANENT, StatusType.PERMANENT_STACKABLE:
			pass  # never decay

func tick_enemy(character: Enemy) -> void:
	on_turn_start_enemy(character)
	match status_type:
		StatusType.DECAYING:
			stacks -= 1
		StatusType.PERMANENT, StatusType.PERMANENT_STACKABLE:
			pass  # never decay

## Returns true when the effect should be removed
func is_expired() -> bool:
	match status_type:
		StatusType.DECAYING:
			print(stacks)
			return stacks <= 0
		StatusType.PERMANENT, StatusType.PERMANENT_STACKABLE:
			return false
	return false

## Called when the same effect is applied again
func on_stack_added(character: Character,amount:int) -> void:
	match status_type:
		StatusType.PERMANENT:
			pass  # non-stackable, do nothing
		StatusType.PERMANENT_STACKABLE, StatusType.DECAYING:
			print(amount)
			stacks = min(stacks + amount, max_stacks)

func on_stack_added_enemy(character: Enemy,amount:int) -> void:
	match status_type:
		StatusType.PERMANENT:
			pass  # non-stackable, do nothing
		StatusType.PERMANENT_STACKABLE, StatusType.DECAYING:
			print(amount)
			stacks = min(stacks + amount, max_stacks)
