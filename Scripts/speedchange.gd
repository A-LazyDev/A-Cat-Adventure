extends Area2D

@onready var player: CharacterBody2D = %Player


func _on_body_entered(body: Node2D) -> void:
	player.SPEED = randi_range(100,500)
	queue_free()
