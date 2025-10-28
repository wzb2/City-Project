extends Node3D

class_name Player

const KEYBOARD_PAN_SENSITIVITY = 0.05
const TOUCH_SENSITIVITY = 0.005
const MAX_MOVE_SPEED: float = 50
const MIN_MOVE_SPEED: float = 1
const MOVE_SPEED_INCREMENT: float = 0.5

const THIRD_PERSON_OFFSET: float = 10

const X_Z_BOUNDS_MARGIN: float = 20

const FLIGHT_SIM_CAMERA_OFFSET: Vector3 = Vector3(0, 0.636, -0.5)

@onready var water_mesh: PlaneMesh = %Water.mesh
@onready var map_scale: float = %MapStuff.scale.x
@onready var relative_rotation: Vector3 = rotation

var plane: FlightSimPlane = null

var move_speed: float = 10:
	set(value):
		move_speed = clamp(value, MIN_MOVE_SPEED, MAX_MOVE_SPEED)

func _physics_process(delta: float) -> void:
	if Options.current_mode == Options.Mode.FLIGHT_SIM:
		if not plane:
			plane = preload("res://scenes/plane.tscn").instantiate()
			%PlaneStartingPos.add_child(plane)
		
		if Options.current_flight_sim_perspective == Options.FlightSimPerspective.THIRD:
			%CameraTransform.position.z = -THIRD_PERSON_OFFSET
			%CameraTransform.rotation.y = PI
		else:
			%CameraTransform.position.z = 0
			%CameraTransform.rotation.y = 0
		pass
		
		transform = plane.global_transform * Transform3D(Basis.from_euler(relative_rotation), Vector3.ZERO).translated(FLIGHT_SIM_CAMERA_OFFSET)
	else:
		var movement: Vector3 = Vector3(Input.get_axis("a", "d"), Input.get_axis("down", "up"), Input.get_axis("w", "s")).normalized()
		position += movement.rotated(Vector3.RIGHT, relative_rotation.x).rotated(Vector3.UP, relative_rotation.y) * delta * move_speed * GlobalUnits.IRL_METERS_PER_GAME_METER
		
		position.y = max(position.y, %Water.position.y + 0.1)
		
		position.x = clamp(position.x, map_scale * (-water_mesh.size.x * 0.5 + water_mesh.center_offset.x) - X_Z_BOUNDS_MARGIN, map_scale * (water_mesh.size.x * 0.5 + water_mesh.center_offset.x) + X_Z_BOUNDS_MARGIN)
		position.z = clamp(position.z, map_scale * (-water_mesh.size.y * 0.5 + water_mesh.center_offset.z) - X_Z_BOUNDS_MARGIN, map_scale * (water_mesh.size.y * 0.5 + water_mesh.center_offset.z) + X_Z_BOUNDS_MARGIN)
		
		%CameraTransform.position.z = 0
		plane = null
		rotation = relative_rotation
		
	relative_rotation.y += -Input.get_axis("pan_left", "pan_right") * KEYBOARD_PAN_SENSITIVITY
	relative_rotation.x += -Input.get_axis("pan_up", "pan_down") * KEYBOARD_PAN_SENSITIVITY
	
	relative_rotation.x = clamp(relative_rotation.x, -PI*0.5, PI*0.5)

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventScreenDrag:
		if event.screen_relative.length() < 150:
			relative_rotation.y += -event.screen_relative.x * TOUCH_SENSITIVITY
			if Options.current_mode == Options.Mode.FLIGHT_SIM and Options.current_flight_sim_perspective == Options.FlightSimPerspective.THIRD:
				relative_rotation.x -= -event.screen_relative.y * TOUCH_SENSITIVITY
			else:
				relative_rotation.x += -event.screen_relative.y * TOUCH_SENSITIVITY
			get_viewport().set_input_as_handled()
	elif event is InputEventMouseButton:
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
		if event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			move_speed -= MOVE_SPEED_INCREMENT
		elif event.button_index == MOUSE_BUTTON_WHEEL_UP:
			move_speed += MOVE_SPEED_INCREMENT
	
	relative_rotation.x = clamp(relative_rotation.x, -PI*0.5, PI*0.5)
	%CameraTransform.rotation.y = 0
	
	if Input.is_action_just_pressed("esc"):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	
