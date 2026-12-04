extends Control

signal animation_done

@onready var animation_player : AnimationPlayer = $TextBoxLayer/AnimationPlayer
@onready var dialog_line = %DialogText
@onready var speaker_name = %SpeakerName
@onready var character = $Character
var dialog_index : int

const dialog_lines: Array[String] = [
	"Blue: I'm blue da ba dee",
	"Yellow: Hey whats up",
	"Red: Redle me this"
]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	dialog_index = 0
	process_current_line()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("action"):
		skipText()
	if (animation_player.is_playing()):
		pass
	else:
		animation_done.emit()
	

func skipText():
	if (animation_player.is_playing()):
		animation_player.seek(1,true,true)
	else:
		dialog_index += 1
		animation_player.play("reveal_text")
		process_current_line()

func parse_line(line: String):
	var line_info = line.split(":")
	assert(len(line_info) >=2)
	return {
		"speaker_name": line_info [0],
		"dialog_line": line_info[1]
	}

func process_current_line():
	var line = dialog_lines[dialog_index]
	var line_info = parse_line(line)
	speaker_name.text = line_info["speaker_name"]
	dialog_line.text = line_info["dialog_line"]
	character.change_character(line_info["speaker_name"])
