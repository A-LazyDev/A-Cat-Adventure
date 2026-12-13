extends Control

@onready var label: Label = $Label



#label.text("Congrats on finishing the game! :D \nYour time is" + Global.timer + "." )


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/game.tscn")
