extends Node2D

@onready var player: CharacterBody2D = %Player
@onready var tongue: Sprite2D = $Tongue
@onready var tonguecolli: CollisionShape2D = $Tongue/Area2D/CollisionShape2D
@onready var frog: AnimatedSprite2D = $AnimatedSprite2D

const PushBack = -50

func _ready() -> void:
	tongue.hide()
	tonguecolli.disabled = true

	
func _process(delta: float) -> void:
	
	if frog.frame == 4:
		tongue.show()
		tonguecolli.disabled = false
	else:
		tongue.hide()
		tonguecolli.disabled = true

func _on_area_2d_body_entered(body: Node2D) -> void:
	player.velocity.y = PushBack
