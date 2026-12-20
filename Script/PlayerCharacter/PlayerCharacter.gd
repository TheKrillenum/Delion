extends CharacterBody3D

@export var player_camera_view: Camera3D

const SPEED = 5.0
const JUMP_VELOCITY = 4.5

var register_mouse: bool = false

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("Strafe_left", "Strafe_right", "Move_forward", "Move_backward")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
	
	if(Input.is_action_just_pressed("Test")):
		if(Input.mouse_mode != Input.MOUSE_MODE_CAPTURED):
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
			register_mouse = true
		else:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
			register_mouse = false
	
	move_and_slide()


func _unhandled_input(event: InputEvent) -> void:
	
	if(!register_mouse):
		return
	
	if event is InputEventMouseMotion:
		var horizontal_update: float = event.screen_relative.x
		var vertical_update: float = event.screen_relative.y
		
		rotation.y += horizontal_update * 0.1
