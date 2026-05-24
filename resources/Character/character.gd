extends Resource

class_name Character

@export var character_name: String 
@export var character_details: String 
@export var MAX_HEALTH: int
@export var img: Texture2D

@export var passive: Passive
@export var skills: Array[BaseSkill]
@export var ultimate_skill: BaseUltimateSkill
@export var weapon: Weapon

var status_effects: Array[StatusEffect] = []
var character_index: int = 0
var max_energy: int = 2
var energy: int = max_energy
var current_health: int 
var shield: int
var ultimate_buildup:int = 0
@export var ultimate_threshold: int 

func _init():
	current_health = MAX_HEALTH
	shield = 0

func get_character_name():
	return character_name
	
func get_img():
	return img

func get_character_index():
	return character_index

func set_character_index(new_index):
	character_index = new_index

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

func get_weapon():
	return weapon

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

func give_healing(heal_value):
	return passive.on_healing(self, heal_value)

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
	if skills.size() > 0:
		return skills[index].get_skill_name()

func get_skill_detail(index: int):
	if skills.size() > 0:
		return skills[index].get_detail()
	
func reset_turn():
	reset_energy()
	for skill in skills:
		skill.used = false

### status effects
func apply_status(effect: StatusEffect,amount:int) -> void:
# Check if already applied — stack it instead
	for existing in status_effects:
		if existing.get_script() == effect.get_script():
			existing.on_stack_added(self,amount)
			return
	var new_effect = effect.duplicate()
	new_effect.stacks = min(amount, new_effect.max_stacks)  # apply initial amount
	status_effects.append(new_effect)

func tick_status_effects() -> void:
	for effect in status_effects:
		#effect.on_turn_start(self)
		effect.tick(self)
	_clean_expired_effects()

func _clean_expired_effects() -> void:
	for effect in status_effects.duplicate():  # duplicate to safely remove while iterating
		if effect.is_expired():
			status_effects.erase(effect)

### ULTIMATE STUFF
func add_ultimate_buildup(ultimate_build:int ):
	ultimate_buildup = min(ultimate_build + ultimate_buildup, ultimate_threshold)
	
func remove_ultimate_buildup(ultimate_build_remove:int ):
	ultimate_buildup = max(ultimate_buildup - ultimate_build_remove, 0)
	
func reset_ultimate_buildup():
	ultimate_buildup = 0
	
func use_ultimate():
	###TODO: Targeting, energy usage, UI selection
	if ultimate_buildup == ultimate_threshold:
		ultimate_skill.use_skill([],[],[],[],[],Weapon.new())
		reset_ultimate_buildup()
	else:
		print("only ", ultimate_buildup, "/", ultimate_threshold)
