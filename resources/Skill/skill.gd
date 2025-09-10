extends Resource

class_name BaseSkill

@export var skill_name: String = "Enter name"
@export var skill_detail: String = "Enter detail"
@export var energy_cost: int = 0
@export var unltimate_build: int = 0
@export var target_type: GlobalEmuns.SkillTargetType
@export var target_amount: int
var used: bool = false


func use_skill(enemy_targets: Array[Enemy],ally_targets: Array[Character], weapon: Weapon):
	print_debug("No skill Found")

func get_used():
	return used

func set_used(state:bool):
	used = state

func get_energy_cost():
	return energy_cost

func get_target_type():
	return target_type

func get_target_amount():
	return target_amount

func get_skill_name():
	return skill_name

func get_skill_detail():
	return skill_detail

func get_detail():
	return "%s\nEnergy Cost: %d \n%s " % [get_skill_name(), get_energy_cost(), get_skill_detail()]
