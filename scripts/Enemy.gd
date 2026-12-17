extends CharacterBody2D


const SPEED = 50.0
const JUMP_VELOCITY = -400.0

@onready var ray_cast_2d_left: RayCast2D = $RayCast2DLeft
@onready var ray_cast_2d_right: RayCast2D = $RayCast2DRight

# Get the gravity from the project settings to be synced with RigidBody nodes.
var gravity: int = ProjectSettings.get_setting("physics/2d/default_gravity")

var x_direction = -1

func _physics_process(delta: float) -> void:
	# Add the gravity.
	
	if is_on_wall():
		x_direction *= -1
		
	if not ray_cast_2d_left.is_colliding() and is_on_floor() and x_direction == -1:
		x_direction = 1
	
	if not ray_cast_2d_right.is_colliding() and is_on_floor() and x_direction == 1:
		x_direction = -1
		
	if not is_on_floor():
		velocity.y += gravity * delta

	velocity.x = x_direction * SPEED

	move_and_slide()

func stomped():
	print("ouchie")
	queue_free()
	return { "bounce": true }
