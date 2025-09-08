extends Node

enum PassiveType {
	ON_DAMAGE_RECIEVED,
	ON_ATTACK_DEALT,
	ON_DEATH,
	ON_SKILL_USED,
	START_OF_TURN,
	END_OF_TURN,
	START_OF_BATTLE
}


enum SkillTag {
	HEALING, 		#Anything that does healing
	DAMAGE, 			#Any damaging
	SHIELD,			#Any shielding
	INFLICT_STATUS,	#anything that inflicts status
	LIFE_STEAL,		#Anything that steals life when damage
	REPOSITION,		#Anything that repositions people
	AOE, 			#Multiple target at same time
	CHAIN, 			#Multiple single target
	BUFF,			
	DEBUFF,
	ENERGY,			#Anything that gains or remove energy
	CRITICAL,
	SPECIAL,
}

enum SkillTargetType {
	ALLY_SINGLE,
	ALLY_MULTIPLE,
	ALLY_ALL,
	ENEMY_SINGLE,
	ENEMY_MULTIPLE,
	ENEMY_ALL,
	SELF,
	ALL				#ALL characters
}

enum WeaponType { 
	NO_WEAPON,
	SHIELD,
	NORMAL,
	LONG_RANGE,
	MAGIC
}

enum StatusEffect { 
	SHOCK,
	FREEZE,
	BURN,
	BLEED,
	FRAGILE,
	WEAKEN,
	HEAVY
}

enum GameState {
	PLAYER_TURN,
	ENEMY_ACTION,
	ENEMY_INTENT,
	END_TURN
}

enum TurnStatus {
	TURN_SKILL_SELECT,
	TURN_CHARACTER_SELECT,
	TURN_TARGETING
}
