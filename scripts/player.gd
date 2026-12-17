extends CharacterBody2D


const SPEED = 100.0
const JUMP_VELOCITY = -400.0
const BOUNCE_JUMP_VELOCITY = -200.0
const BOUNCE_VELOCITY = -100.0

# Get the gravity from the project settings to be synced with RigidBody nodes.
var gravity: int = ProjectSettings.get_setting("physics/2d/default_gravity")
@onready var feet_raycast: RayCast2D = $FeetRaycast


func _physics_process(delta: float) -> void:
	var collider_result
	if feet_raycast.is_colliding():
		var collider = feet_raycast.get_collider()
		if(collider):
			if collider.has_method("stomped"):
				collider_result = collider.stomped()
	
	if collider_result and collider_result.bounce:
		if Input.is_action_pressed("ui_accept"):
			velocity.y = BOUNCE_JUMP_VELOCITY
		else:
			velocity.y = BOUNCE_VELOCITY
		
	if not is_on_floor():
		velocity.y += gravity * delta
		
	if not Input.is_action_pressed("ui_accept") and not is_on_floor() and velocity.y < 0:
		velocity.y = 0

	# Handle jump.
	if Input.is_action_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
