extends CharacterBody3D

const MOUSE_SPEED = 0.04
const SPEED = 5.0
const JUMP_VELOCITY = 11

var Xform : Transform3D

func _physics_process(delta: float):
	
	var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY


	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()

	if is_on_floor():
		align_with_floor($RayCast3D.get_collision_normal())
		global_transform = global_transform.interpolate_with(Xform, 0.3)
	elif not is_on_floor():
		align_with_floor(Vector3.UP)
		global_transform = global_transform.interpolate_with(Xform, 0.3)

	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()
	
	$Camera_Controller.position = lerp($Camera_Controller.position, position, 0.1)
	$Camera_Controller.rotation.y = lerp_angle(rotation.y, $Camera_Controller.rotation.y, 0.8)
	$Camera_Controller.rotation.z = lerp_angle(rotation.z, $Camera_Controller.rotation.z, 0.95)
	
	if Global.mouse_input_right:
		rotate_y(-MOUSE_SPEED)
	if Global.mouse_input_left:
		rotate_y(MOUSE_SPEED)
		

func align_with_floor(_floor_normal):
	Xform = global_transform
	Xform.basis.y = _floor_normal
	Xform.basis.x = -Xform.basis.z.cross(_floor_normal)
	Xform.basis = Xform.basis.orthonormalized()

func bounce():
	velocity.y = JUMP_VELOCITY * 0.7
