extends CanvasLayer

class_name Hud

@export var player: Player
@export var menu: Menu

var dragging_speed_bar: bool = false

@onready var touchscreen_buttons: Array[TouchScreenButton] = [%TouchScreenButtonA, %TouchScreenButtonD, %TouchScreenButtonDown, %TouchScreenButtonS, %TouchScreenButtonUp, %TouchScreenButtonW, %SpeedBarButton]

func _ready() -> void:
	%SpeedBar.min_value = Player.MIN_MOVE_SPEED
	%SpeedBar.max_value = Player.MAX_MOVE_SPEED

func _process(delta: float) -> void:
	%SpeedBar.value = player.move_speed
	
	for btn in touchscreen_buttons:
		if Options.menu_open:
			btn.hide()
		else:
			btn.show()
	
	
	if player.plane:
		var move_speed_percentage: float = (player.move_speed - Player.MIN_MOVE_SPEED) / (Player.MAX_MOVE_SPEED - Player.MIN_MOVE_SPEED)
		player.plane.throttle = move_speed_percentage
		
		%TouchScreenButtonUp.action = "w"
		%TouchScreenButtonDown.action = "s"
	else:
		%TouchScreenButtonUp.action = "up"
		%TouchScreenButtonDown.action = "down"

func _input(event: InputEvent) -> void:
	if event is InputEventScreenDrag:
		if dragging_speed_bar:
			var shape: RectangleShape2D = %SpeedBarButton.shape
			var local_event_pos: Vector2 = %SpeedBarButton.to_local(event.position)
			if shape.get_rect().has_point(local_event_pos):
				player.move_speed = Player.MIN_MOVE_SPEED + ((local_event_pos.x + shape.size.x * 0.5) / shape.size.x) * (Player.MAX_MOVE_SPEED - Player.MIN_MOVE_SPEED)


func _on_touch_screen_button_pressed() -> void:
	dragging_speed_bar = true

func _on_touch_screen_button_released() -> void:
	dragging_speed_bar = false


func _on_menu_button_pressed() -> void:
	menu.show()



func _on_control_gui_input(event: InputEvent) -> void:
	%Control.accept_event()


func _on_control_1_gui_input(event: InputEvent) -> void:
	%Control1.accept_event()


func _on_speed_bar_gui_input(event: InputEvent) -> void:
	%SpeedBar.accept_event()
