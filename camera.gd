extends CharacterBody3D

const SENSITIVITY = 0.0025
const SPEED = 5
const VERTICAL_SPEED = 5
@onready var camera: Camera3D = $Camera3D

func _ready() -> void:
	pass
	
func _process(delta: float) -> void:
	var input_dir = Input.get_vector("move_left", "move_right", "move_front", "move_back")
	var direction = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
		velocity.y = direction.y * SPEED
	else:
		velocity.x = lerp(velocity.x, direction.x * SPEED, delta * 7.0)
		velocity.z = lerp(velocity.z, direction.z * SPEED, delta * 7.0)
		velocity.y = lerp(velocity.y, direction.y * SPEED, delta * 7.0)
	move_and_slide()
	
	if Input.is_action_pressed("move_down"):
		position.y -= delta * VERTICAL_SPEED
	if Input.is_action_pressed("move_up"):
		position.y += delta * VERTICAL_SPEED

	if Input.is_action_just_pressed("mouse_click") == true:
			var mouse = get_viewport().get_mouse_position()
			var ray_pos = Plane(Vector3.UP, 0).intersects_ray(camera.project_ray_origin(mouse), camera.project_ray_normal(mouse))
			Global.mouse_click_position = ray_pos

"""
raycastcode

var mouse = get_viewport().get_mouse_position()
	var ray_pos = Plane(Vector3.UP, target_height).intersects_ray(camera.project_ray_origin(mouse), camera.project_ray_normal(mouse))"""

func _unhandled_input(event: InputEvent) -> void:
	
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			rotation.y -= event.relative.x * SENSITIVITY
			rotation.x -= event.relative.y * SENSITIVITY
			rotation.x = clamp(rotation.x,deg_to_rad(-90),deg_to_rad(0))
	
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_RIGHT:
		if event.is_pressed():
			Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
		else:
			Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	pass
