extends Resource

class_name Character

@export var character_name: String 
@export var character_details: String 
@export var MAX_HEALTH: int
@export var img: Texture2D

@export var skills: Array[Skill]
@export var weapon: Weapon

var max_energy: int = 2
var energy: int = max_energy
var current_health: int 
var shield: int

func _init():
	current_health = MAX_HEALTH
	shield = 0

func get_character_name():
	return character_name

func get_img():
	return img

func get_max_health():
	return MAX_HEALTH

func get_current_health():
	return current_health

func get_max_energy():
	return max_energy

func get_energy():
	return energy

func set_max_health(new_health: int):
	MAX_HEALTH = new_health

func set_current_health(new_health: int):
	current_health = new_health

func get_weapon_damage():
	return weapon.damage;

func get_weapon_type():
	return weapon.weapon_type

func get_skills():
	return skills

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
	return current_health <= 0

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

func reset_energy():
	energy = max_energy

func reduce_energy(amount):
	energy -= amount

func add_energy(amount):
	energy += amount

func get_details():
	return "%s\nHP: %d / %d\nEnergy: %d / %d " % [get_character_name(), get_current_health(), get_max_health(), get_energy(), get_max_energy()]

func get_skill_name(index:int):
	return skills[index].get_skill_name()

func get_skill_detail(index: int):
	return skills[index].get_detail()

func reset_turn():
	reset_energy()
	for skill in skills:
		skill.used = false
