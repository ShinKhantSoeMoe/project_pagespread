extends Resource

class_name Enemy

@export var enemy_name: String 
@export var MAX_HEALTH: int
@export var img: Texture2D
var enemy_index: int = 0
var current_health: int 
var shield: int
var status_effects: Array[StatusEffect] = []


func get_enemy_index():
	return enemy_index

func set_enemy_index(new_index):
	enemy_index = new_index

func _init():
	current_health = MAX_HEALTH
	shield = 0

func get_img():
	return img

func get_max_health():
	return MAX_HEALTH

func get_current_health():
	return current_health

func take_damage(damage_value):
	damage_value = damage_value
	if shield > 0:
		if shield <= damage_value:
			current_health -= (damage_value - shield)
			shield = 0
		else:
			shield -= damage_value
	else:
		current_health -= damage_value
	check_lethal_damage()
	
func check_lethal_damage():
	if current_health <=0:
		current_health = 0

func get_shield(shield_value):
	shield += shield_value

func loss_all_shield():
	shield = 0

func add_sheild(amount:int):
	shield += amount

func heal(heal_value):
	current_health += heal_value
	if current_health > MAX_HEALTH:
		current_health = MAX_HEALTH

func apply_status(effect: StatusEffect,amount:int) -> void:
# Check if already applied — stack it instead
	for existing in status_effects:
		if existing.get_script() == effect.get_script():
			existing.on_stack_added_enemy(self,amount)
			return
	var new_effect = effect.duplicate()
	new_effect.stacks = min(amount, new_effect.max_stacks)  # apply initial amount
	status_effects.append(new_effect)

func tick_status_effects() -> void:
	for effect in status_effects:
		#effect.on_turn_start(self)
		effect.tick_enemy(self)
	_clean_expired_effects()

func _clean_expired_effects() -> void:
	for effect in status_effects.duplicate():  # duplicate to safely remove while iterating
		if effect.is_expired():
			status_effects.erase(effect)
