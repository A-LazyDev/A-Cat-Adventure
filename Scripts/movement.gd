extends CharacterBody2D

@onready var cat: AnimatedSprite2D = $AnimatedSprite2D
var SPEED = 200.0
const JUMP_VELOCITY = -350.0
const BOOST_VELOCITY = -425.0
const jumps = 2
var jumped = 0
var height:int = position.y
func _ready() -> void:
	position.x = 0
	position.y = -30
	SPEED = 200


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		cat.play("jump")

	# Handle jump.
	if Input.is_action_just_pressed("ui_up") and jumped <= jumps:
		jumped +=1
		if jumped == 1:
			velocity.y = BOOST_VELOCITY
		else:
			velocity.y = JUMP_VELOCITY
		
	
	if is_on_floor():
		jumped = 0
	
		
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction == -1:
		cat.flip_h = true
	elif direction == 1:
		cat.flip_h = false
	
	if direction:
		velocity.x = direction * SPEED
		
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		cat.play("walking")

	
	move_and_slide()

func _process(delta: float) -> void:
	height = (position.y)
