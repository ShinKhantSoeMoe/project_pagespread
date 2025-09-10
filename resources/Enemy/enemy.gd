extends Resource

class_name Enemy

@export var enemy_name: String 
@export var MAX_HEALTH: int
@export var img: Texture2D

var current_health: int 
var shield: int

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
