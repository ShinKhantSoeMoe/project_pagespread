extends Node2D

@onready var party_manager: Node2D = $PartyManager
@onready var enemy_manager: Node2D = $EnemyManager
var selected_skill_index = 0
var selected_character: Character
var all_skills 
var selected_skill: BaseSkill 
var enemy_target: Array[Enemy] 
var ally_target: Array[Character]
var turn_state: GlobalEmuns.GameState = GlobalEmuns.GameState.PLAYER_TURN

func _ready() -> void:
	selected_character = party_manager.get_character(0)
	all_skills = selected_character.get_skills()
	enemy_target.append(enemy_manager.get_character(0)) 
	ally_target.append(party_manager.get_character(0))
	UIBus.emit_gui_updated(selected_character,selected_skill_index)

func _process(delta: float) -> void:
	handle_turn_logic()

func handle_player_inputs() -> void:
	"""
	Intercept player inputs.
	"""
	if Input.is_action_just_pressed("comfirm"):
		selected_skill = all_skills[selected_skill_index]
		if selected_skill.get_used():
			print('skill already used')
		else:
			if selected_character.energy < selected_skill.get_energy_cost():
				print('not enough energy')
			else:
				selected_skill.use_skill(enemy_target,ally_target,selected_character.get_weapon())
				selected_character.reduce_energy(selected_skill.get_energy_cost())
				selected_character.add_ultimate_buildup(selected_skill.unltimate_build)
				print("Ultimate build: ", selected_character.ultimate_buildup)
				selected_skill.set_used(true)
				if selected_character.energy <= 0:
					switch_turn_state(GlobalEmuns.GameState.ENEMY_ACTION)
					selected_skill_index = 0
	if Input.is_action_just_pressed("back"):
		pass
	if Input.is_action_just_pressed("left"):
		selected_skill_index = max(selected_skill_index-1,0)
		UIBus.emit_gui_updated(selected_character,selected_skill_index)
	if Input.is_action_just_pressed("right"):
		selected_skill_index = min(selected_skill_index+1,2)
		UIBus.emit_gui_updated(selected_character,selected_skill_index)
	if Input.is_action_just_pressed("ult"):
		selected_character.use_ultimate()
	if Input.is_action_just_pressed("skip"):
		switch_turn_state(GlobalEmuns.GameState.ENEMY_ACTION)

func handle_turn_logic():
	"""
	Handles logic for taking turns (such as player actions, enemy actions, or other actions like arena actions)
	"""
	###TODO: UI update every frame, change to signals
	UIBus.emit_character_updated(ally_target)
	UIBus.emit_enemy_updated(enemy_target)
	
	###NOTE: Turn handler
	if turn_state == GlobalEmuns.GameState.PLAYER_TURN:
		handle_player_inputs()
	elif turn_state == GlobalEmuns.GameState.ENEMY_ACTION:
		###TODO: Right now is testing, add enemy AI
		if Input.is_action_just_pressed("comfirm"):
			switch_turn_state(GlobalEmuns.GameState.PLAYER_TURN)
			party_manager.reset_party_turn()

func switch_turn_state(new_state: GlobalEmuns.GameState):
	"""
	Switches current turn state to a new given state.
	new_state (GlobalEnums.GameState)
	"""
	UIBus.emit_gui_updated(selected_character,selected_skill_index)
	turn_state = new_state
