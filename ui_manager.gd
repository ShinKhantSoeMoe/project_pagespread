extends Control

@onready var character_ui_list := $Party.get_children()
@onready var enemy_ui_list := $EnemyParty.get_children()
@onready var portrit := $GUI/Portrait
@onready var details: Label = $GUI/Details
@onready var passive: Label = $GUI/Passive
@onready var skill_1: Label = $GUI/Skill1
@onready var skill_2: Label = $GUI/Skill2
@onready var skill_3: Label = $GUI/Skill3
@onready var ulitimate: Label = $GUI/Ulitimate
@onready var move: Label = $GUI/Move
@onready var skill_detail: Label = $GUI/SkillDetail
const StatusEffectIcon = preload("res://resources/StatusEffects/StatusEffectIcon.tscn")
var skills: Array = []

func _ready():
	skills = [skill_1,skill_2,skill_3,move]
	UIBus.UpdateCharacterStats.connect(_on_character_updated)
	UIBus.UpdateEnemyStats.connect(_on_enemy_updated)
	UIBus.UpdateGUI.connect(_on_gui_updated)
	UIBus.UpdateTarget.connect(_on_target_updated)
	UIBus.UpdateEnemyTarget.connect(_on_enemy_target_updated)
	UIBus.UpdateStatusEffect.connect(_on_status_effect_updated)
	UIBus.UpdateEnemyStatusEffect.connect(_on_enemy_status_effect_updated)

func _on_character_updated(characters: Array[Character],character_index: int) -> void:
	for i in range(characters.size()): 
		if i >= character_ui_list.size():
			continue
		var char = characters[i]
		var ui = character_ui_list[i]
		if i == character_index:
			ui.get_node("HpBar").modulate = Color(1, 0, 0,1)
		else:
			ui.get_node("HpBar").modulate = Color(1, 1, 1,1)
		ui.get_node("Portrait").texture = char.get_img()
		ui.get_node("HpBar").max_value = char.get_max_health()
		ui.get_node("HpBar").value = char.get_current_health()
		ui.get_node("HpBar/HpLabel").text = str(char.get_current_health())
		ui.get_node("EnergyBar").max_value = char.get_max_energy()
		ui.get_node("EnergyBar").value = char.get_energy()
		ui.get_node("EnergyBar/EnergyLabel").text = str(char.get_energy())

func _on_enemy_updated(enemies: Array[Enemy]) -> void:
	for i in range(enemies.size()): 
		if i >= enemy_ui_list.size():
			continue
		var char = enemies[i]
		var ui = enemy_ui_list[i]
		ui.get_node("Portrait").texture = char.get_img()
		ui.get_node("HpBar").max_value = char.get_max_health()
		ui.get_node("HpBar").value = char.get_current_health()
		ui.get_node("HpBar/HpLabel").text = str(char.get_current_health())

func _on_gui_updated(character: Character, skill_index: int) -> void:
	portrit.texture = character.get_img()
	details.text = str(character.get_details())
	skill_1.text = character.get_skill_name(0)
	skill_2.text = character.get_skill_name(1)
	skill_3.text = character.get_skill_name(2)
	for i in range(skills.size()):
		skills[i].modulate = Color(1, 1, 1,1)
	skills[skill_index].modulate = Color(1, 0, 0,1) 
	skill_detail.text = character.get_skill_detail(skill_index)

func _on_target_updated(characters: Array[Character],character_index: int) -> void:
	for i in range(characters.size()): 
		if i >= character_ui_list.size():
			continue
		var char = characters[i]
		var ui = character_ui_list[i]
		if i == character_index:
			ui.get_node("Portrait").modulate = Color(1, 0, 0,1)
		else:
			ui.get_node("Portrait").modulate = Color(1, 1, 1,1)

func _on_enemy_target_updated(enemies: Array[Enemy],character_index: int) -> void:
	for i in range(enemies.size()): 
		if i >= enemy_ui_list.size():
			continue
		var char = enemies[i]
		var ui = enemy_ui_list[i]
		if i == character_index:
			ui.get_node("Portrait").modulate = Color(1, 0, 0,1)
		else:
			ui.get_node("Portrait").modulate = Color(1, 1, 1,1)

func _on_status_effect_updated(characters: Array[Character]) -> void:
	for i in range(characters.size()):
		if i >= character_ui_list.size():
			continue
		_refresh_status_icons(character_ui_list[i], characters[i].status_effects)

func _on_enemy_status_effect_updated(enemies: Array[Enemy]) -> void:
	for i in range(enemies.size()):
		if i >= enemy_ui_list.size():
			continue
		_refresh_status_icons(enemy_ui_list[i], enemies[i].status_effects)

func _refresh_status_icons(ui: Control, effects: Array[StatusEffect]) -> void:
	
	var container = ui.get_node("StatusEffects")
	# Clear old icons
	for child in container.get_children():
		child.queue_free()
	# Rebuild from current effects
	for effect in effects:
		var icon = StatusEffectIcon.instantiate()
		container.add_child(icon)
		icon.setup(effect)
