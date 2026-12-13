extends CanvasLayer

@onready var label: Label = $Label
@onready var player: CharacterBody2D = %Player
@onready var endlabel: Label = $"../Label"

var section = 0
var timer = 0

func _process(delta: float) -> void:
	section = (player.height) / -250
	label.text = "Speed: " + str(player.SPEED) + "\nSection: " + str(section) + "\nTime: " + str(int(timer))
	endlabel.text = "Congrats! Your time is " + str(int(timer))

func _physics_process(delta: float) -> void:
	timer += 0.1
