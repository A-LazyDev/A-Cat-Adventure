extends AnimatableBody2D


@onready var timer: Timer = $Timer
@onready var animation: AnimatedSprite2D = $AnimatedSprite2D
@onready var collisionzone: CollisionShape2D = $Area2D/CollisionShape2D
@onready var player: CharacterBody2D = %Player




var JUMP_BOOST = -500



func _on_area_2d_body_entered(body: Node2D) -> void:
	player.velocity.y = JUMP_BOOST
	collisionzone.disabled = true
	animation.play()
	timer.start()
	JUMP_BOOST = randi_range(-300,-800)
	


func _on_timer_timeout() -> void:
	collisionzone.disabled = false
	animation.stop()
