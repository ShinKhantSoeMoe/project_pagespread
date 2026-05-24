extends Node2D

@onready var party_manager: Node2D = $PartyManager
@onready var enemy_manager: Node2D = $EnemyManager
var selected_skill_index = 0
var selected_character: Character
var selected_character_index = 0
var selected_target_index = 0
var all_skills 
var selected_skill: BaseSkill 
var enemy_target: Array[Enemy] 
var ally_target: Array[Character]
var turn_state: GlobalEmuns.GameState = GlobalEmuns.GameState.PLAYER_TURN
var skill_state: GlobalEmuns.TurnStatus = GlobalEmuns.TurnStatus.TURN_CHARACTER_SELECT
var target_type: GlobalEmuns.SkillTargetType
var target_amount: int =0
var current_target_amount =0
var targeting_finished = false

func _ready() -> void:
	selected_character = party_manager.get_character(selected_character_index)
	all_skills = selected_character.get_skills()
	UIBus.emit_gui_updated(selected_character,selected_skill_index)

func _process(delta: float) -> void:
	handle_turn_logic()

func handle_targeting():
	if current_target_amount == target_amount:
		if Input.is_action_just_pressed("comfirm"):
			selected_skill = all_skills[selected_skill_index]
			if selected_skill.get_used() and not selected_skill.get_infinite_used():
				print('skill already used')
			else:
				if selected_character.energy < selected_skill.get_energy_cost():
					print('not enough energy')
				else:
					
					selected_skill.use_skill(enemy_manager,party_manager,selected_character_index,enemy_target,ally_target,selected_character.get_weapon())
					selected_character.reduce_energy(selected_skill.get_energy_cost())
					selected_skill.set_used(true)
					selected_character.add_ultimate_buildup(selected_skill.unltimate_build)
					print("Ultimate build: ", selected_character.ultimate_buildup)
					current_target_amount  = 0
					if selected_character.energy <= 0:
						print('out of energy, use another character')
						switch_skill_state(GlobalEmuns.TurnStatus.TURN_CHARACTER_SELECT)
						selected_skill_index = 0
					UIBus.emit_enemy_status_effect_updated(enemy_manager.get_party())
					UIBus.emit_status_effect_updated(party_manager.get_party())
					UIBus.emit_gui_updated(selected_character,selected_skill_index)
	else:
		if target_type == GlobalEmuns.SkillTargetType.ENEMY:
			if Input.is_action_just_pressed("left"):
				selected_target_index = max(selected_target_index-1,0)
				UIBus.emit_enemy_target_updated(enemy_manager.get_party(),selected_target_index)
				UIBus.emit_gui_updated(selected_character,selected_skill_index)
			if Input.is_action_just_pressed("right"):
				selected_target_index = min(selected_target_index+1,enemy_manager.get_party_size()-1)
				UIBus.emit_enemy_target_updated(enemy_manager.get_party(),selected_target_index)
				UIBus.emit_gui_updated(selected_character,selected_skill_index)
			if Input.is_action_just_pressed("comfirm"):
				enemy_target.append(enemy_manager.get_character(selected_target_index)) 
				current_target_amount += 1
				selected_target_index = 0
		if target_type == GlobalEmuns.SkillTargetType.ALLY:
			if Input.is_action_just_pressed("left"):
				selected_target_index = max(selected_target_index-1,0)
				UIBus.emit_target_updated(party_manager.get_party(),selected_target_index)
				UIBus.emit_gui_updated(selected_character,selected_skill_index)
			if Input.is_action_just_pressed("right"):
				selected_target_index = min(selected_target_index+1,party_manager.get_party_size()-1)
				UIBus.emit_gui_updated(selected_character,selected_skill_index)
				UIBus.emit_target_updated(party_manager.get_party(),selected_target_index)
			if Input.is_action_just_pressed("comfirm"):
				ally_target.append(party_manager.get_character(selected_target_index)) 
				current_target_amount += 1
				selected_target_index = 0
		if target_type == GlobalEmuns.SkillTargetType.AllENEMIES:
			if Input.is_action_just_pressed("comfirm"):
				for i in enemy_manager.get_party_size():
					print('v')
					enemy_target.append(enemy_manager.get_character(i))
				current_target_amount += 1
				selected_target_index = 0
	if Input.is_action_just_pressed("back"):
		switch_skill_state(GlobalEmuns.TurnStatus.TURN_SKILL_SELECT)
	if Input.is_action_just_pressed("skip"):
		switch_turn_state(GlobalEmuns.GameState.ENEMY_ACTION)

func handle_skill_select() -> void:
	if Input.is_action_just_pressed("comfirm"):
		selected_skill = all_skills[selected_skill_index]
		target_type = selected_skill.get_target_type()
		target_amount = selected_skill.get_target_amount()
		if target_type == GlobalEmuns.SkillTargetType.ENEMY:
			UIBus.emit_enemy_target_updated(enemy_manager.get_party(),selected_target_index)
		else:
			UIBus.emit_target_updated(party_manager.get_party(),selected_target_index)
		switch_skill_state(GlobalEmuns.TurnStatus.TURN_TARGETING)
	if Input.is_action_just_pressed("back"):
		switch_skill_state(GlobalEmuns.TurnStatus.TURN_CHARACTER_SELECT)
	if Input.is_action_just_pressed("left"):
		selected_skill_index = max(selected_skill_index-1,0)
		UIBus.emit_gui_updated(selected_character,selected_skill_index)
	if Input.is_action_just_pressed("right"):
		selected_skill_index = min(selected_skill_index+1,3)
		UIBus.emit_gui_updated(selected_character,selected_skill_index)
	if Input.is_action_just_pressed("ult"):
		selected_character.use_ultimate()
	if Input.is_action_just_pressed("skip"):
		switch_turn_state(GlobalEmuns.GameState.ENEMY_ACTION)

func handle_character_select():
	if Input.is_action_just_pressed("comfirm"):
		selected_character = party_manager.get_character(selected_character_index)
		all_skills = selected_character.get_skills()
		switch_skill_state(GlobalEmuns.TurnStatus.TURN_SKILL_SELECT)
	if Input.is_action_just_pressed("back"):
		pass
	if Input.is_action_just_pressed("left"):
		selected_character_index = max(selected_character_index-1,0)
		UIBus.emit_gui_updated(selected_character,selected_skill_index)
	if Input.is_action_just_pressed("right"):
		selected_character_index = min(selected_character_index+1,party_manager.get_party_size()-1)
		UIBus.emit_gui_updated(selected_character,selected_skill_index)
	if Input.is_action_just_pressed("skip"):
		switch_turn_state(GlobalEmuns.GameState.ENEMY_ACTION)

func handle_turn_logic():
	UIBus.emit_character_updated(party_manager.get_party(),selected_character_index)
	UIBus.emit_enemy_updated(enemy_manager.get_party())
	if turn_state == GlobalEmuns.GameState.PLAYER_TURN:
		if skill_state == GlobalEmuns.TurnStatus.TURN_CHARACTER_SELECT:
			handle_character_select()
		elif skill_state == GlobalEmuns.TurnStatus.TURN_SKILL_SELECT:
			handle_skill_select()
		elif skill_state == GlobalEmuns.TurnStatus.TURN_TARGETING:
			handle_targeting()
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
	if new_state == GlobalEmuns.GameState.PLAYER_TURN:
		switch_skill_state(GlobalEmuns.TurnStatus.TURN_CHARACTER_SELECT)
		for character in party_manager.get_party():
			character.tick_status_effects()
		UIBus.emit_status_effect_updated(party_manager.get_party())
	if new_state == GlobalEmuns.GameState.ENEMY_ACTION:
		for character in enemy_manager.get_party():
			character.tick_status_effects()
		UIBus.emit_enemy_status_effect_updated(enemy_manager.get_party())
	print(new_state)

func switch_skill_state(new_state: GlobalEmuns.TurnStatus):
	UIBus.emit_gui_updated(selected_character,selected_skill_index)
	skill_state = new_state
	if new_state == GlobalEmuns.TurnStatus.TURN_TARGETING:
		enemy_target.clear()
		ally_target.clear()
