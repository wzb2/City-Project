extends Camera3D

class_name Player

const MOUSE_SENSITIVITY = 0.00007
const TOUCH_SENSITIVITY = 0.002
const MAX_MOVE_SPEED: float = 50
const MIN_MOVE_SPEED: float = 1
const MOVE_SPEED_INCREMENT: float = 0.5

var move_speed: float = 10:
	set(value):
		move_speed = clamp(value, MIN_MOVE_SPEED, MAX_MOVE_SPEED)

func _physics_process(delta: float) -> void:
	var movement: Vector3 = Vector3(Input.get_axis("a", "d"), Input.get_axis("down", "up"), Input.get_axis("w", "s")).normalized()
	position += movement.rotated(Vector3.UP, rotation.y) * delta * move_speed
	

func _unhandled_input(event: InputEvent) -> void:
	if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		var mouse_movement = -Input.get_last_mouse_velocity() * MOUSE_SENSITIVITY
		rotation.y += mouse_movement.x
		rotation.x += mouse_movement.y
	
	if event is InputEventScreenDrag:
		rotation.y += -event.screen_relative.x * TOUCH_SENSITIVITY
		rotation.x += -event.screen_relative.y * TOUCH_SENSITIVITY
	elif event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			move_speed -= MOVE_SPEED_INCREMENT
		elif event.button_index == MOUSE_BUTTON_WHEEL_UP:
			move_speed += MOVE_SPEED_INCREMENT
		
	rotation.x = clamp(rotation.x, -PI*0.5, PI*0.5)
	
	if Input.is_action_just_pressed("esc"):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	elif event is InputEventMouseButton:
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	
