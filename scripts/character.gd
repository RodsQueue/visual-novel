class_name Character
extends Node

@onready var sprite = $AnimatedSprite2D
@onready var is_talking = true

const character_frames = {
	"Blue": preload("res://sprites/blue_frames.tres"),
	"Red": preload("res://sprites/red_frames.tres"),
	"Yellow": preload("res://sprites/yellow_frames.tres")
}

"""enum Name{
	RED,
	YELLOW,
	BLUE
}
const CHARACTER_DETAILS: Dictionary = {
	Name.RED: {
		"name": "Red",
		"gender": "male"
	},
	Name.YELLOW: {
		"name": "Yellow",
		"gender": "female"
	},
	Name.BLUE: {
		"name": "Yellow",
		"gender": "female"
	}
}

static func get_enum_from_string(string_value: String) -> int:
	var upper_string = string_value.to_upper()
	if Name.has(upper_string):
		return Name [upper_string]
	else:
		push_error("Invalid Character name: " + string_value)
		return -1
"""
func _ready() -> void:
	_on_dialog_ui_animation_done()
	pass
	


func change_character(character_name: String, is_talking = true):
	sprite.sprite_frames = character_frames[character_name]
	if is_talking:
		sprite.play("talk")
	else:
		sprite.play("idle")

func _on_dialog_ui_animation_done() -> void:
	sprite.play("idle")
