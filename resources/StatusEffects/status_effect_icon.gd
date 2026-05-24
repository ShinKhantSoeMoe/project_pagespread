extends Control

@onready var label: Label = $Label
@onready var texture_rect: TextureRect = $TextureRect


func setup(effect: StatusEffect) -> void:
	label.text = "%s" % [effect.stacks]
	texture_rect.texture = effect.img
